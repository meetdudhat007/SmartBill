from datetime import timedelta
import uuid

from sqlalchemy.orm import Session

from app.core.config import Settings
from app.core.errors import ConflictException, ForbiddenException, UnauthorizedException
from app.core.security import (
    create_access_token,
    generate_refresh_token,
    hash_password,
    hash_refresh_token,
    utc_now,
    verify_password,
)
from app.models.user import User
from app.repositories.session_repository import SessionRepository
from app.repositories.user_repository import UserRepository
from app.schemas.auth import (
    AuthTokenResponse,
    DeviceInfoPayload,
    LoginRequest,
    LogoutRequest,
    RefreshTokenRequest,
    RegisterRequest,
    UserResponse,
)


class AuthService:
    """Authentication and owner session management service."""

    def __init__(self, db: Session, settings: Settings) -> None:
        self.db = db
        self.settings = settings
        self.users = UserRepository(db)
        self.sessions = SessionRepository(db)

    @staticmethod
    def to_user_response(user: User) -> UserResponse:
        return UserResponse(
            id=user.id,
            email=user.email,
            full_name=user.full_name,
            phone=user.phone,
            is_active=user.is_active,
            has_business_profile=user.business is not None,
            created_at=user.created_at,
            updated_at=user.updated_at,
        )

    def _issue_tokens(
        self,
        user: User,
        device_payload: DeviceInfoPayload | None,
    ) -> AuthTokenResponse:
        device_id: uuid.UUID | None = None
        if device_payload is not None:
            device = self.sessions.upsert_device(
                owner_id=user.id,
                device_uuid=device_payload.device_uuid,
                device_name=device_payload.device_name,
                platform=device_payload.platform,
                app_version=device_payload.app_version,
            )
            device_id = device.id

        extra_claims = {"device_id": str(device_id)} if device_id else None
        access_token, expires_in = create_access_token(
            subject=str(user.id),
            settings=self.settings,
            extra_claims=extra_claims,
        )
        raw_refresh_token = generate_refresh_token()
        refresh_expires_at = utc_now() + timedelta(days=self.settings.refresh_token_expire_days)
        self.sessions.create_refresh_session(
            user_id=user.id,
            device_id=device_id,
            token_hash=hash_refresh_token(raw_refresh_token),
            expires_at=refresh_expires_at,
        )
        self.db.commit()
        self.db.refresh(user)

        return AuthTokenResponse(
            access_token=access_token,
            refresh_token=raw_refresh_token,
            token_type="bearer",
            expires_in=expires_in,
            user=self.to_user_response(user),
        )

    def register(self, payload: RegisterRequest) -> AuthTokenResponse:
        if not self.settings.allow_self_registration:
            raise ForbiddenException(
                message="Account self-registration is disabled in this environment.",
                code="REGISTRATION_DISABLED",
            )

        existing_count = self.users.count_users()
        if existing_count >= self.settings.max_owner_accounts:
            raise ForbiddenException(
                message="An owner account is already provisioned for this SmartBill instance.",
                code="OWNER_ALREADY_PROVISIONED",
            )

        if self.users.get_by_email(payload.email) is not None:
            raise ConflictException(
                message="An account with this email already exists.",
                code="EMAIL_ALREADY_EXISTS",
            )

        user = self.users.create(
            email=payload.email,
            full_name=payload.full_name,
            phone=payload.phone,
            password_hash=hash_password(payload.password),
        )
        return self._issue_tokens(user, payload.device)

    def login(self, payload: LoginRequest) -> AuthTokenResponse:
        user = self.users.get_by_email(payload.email)
        if user is None or not verify_password(payload.password, user.password_hash):
            raise UnauthorizedException(
                message="Invalid email or password.",
                code="INVALID_CREDENTIALS",
            )
        if not user.is_active:
            raise ForbiddenException(
                message="This account is inactive.",
                code="ACCOUNT_INACTIVE",
            )
        return self._issue_tokens(user, payload.device)

    def refresh(self, payload: RefreshTokenRequest) -> AuthTokenResponse:
        token_hash = hash_refresh_token(payload.refresh_token)
        session = self.sessions.get_active_session_by_hash(token_hash)
        if session is None:
            raise UnauthorizedException(
                message="Refresh token is invalid or expired.",
                code="INVALID_REFRESH_TOKEN",
            )

        user = self.users.get_by_id(session.user_id)
        if user is None or not user.is_active:
            raise UnauthorizedException(
                message="User account is unavailable.",
                code="INVALID_REFRESH_TOKEN",
            )

        # Rotate refresh token on each use
        self.sessions.revoke_session_by_hash(user.id, token_hash)
        access_token, expires_in = create_access_token(
            subject=str(user.id),
            settings=self.settings,
            extra_claims={"device_id": str(session.device_id)} if session.device_id else None,
        )
        new_raw_refresh = generate_refresh_token()
        refresh_expires_at = utc_now() + timedelta(days=self.settings.refresh_token_expire_days)
        self.sessions.create_refresh_session(
            user_id=user.id,
            device_id=session.device_id,
            token_hash=hash_refresh_token(new_raw_refresh),
            expires_at=refresh_expires_at,
        )
        self.db.commit()

        return AuthTokenResponse(
            access_token=access_token,
            refresh_token=new_raw_refresh,
            token_type="bearer",
            expires_in=expires_in,
            user=self.to_user_response(user),
        )

    def logout(self, user: User, payload: LogoutRequest) -> None:
        if payload.revoke_all_devices:
            self.sessions.revoke_all_user_sessions(user.id)
        elif payload.refresh_token:
            self.sessions.revoke_session_by_hash(user.id, hash_refresh_token(payload.refresh_token))
        self.db.commit()
