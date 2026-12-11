from fastapi import APIRouter, Body, Depends, status
from sqlalchemy.orm import Session

from app.api.deps import get_current_user
from app.core.config import Settings, get_settings
from app.db.session import get_db
from app.models.user import User
from app.repositories.session_repository import SessionRepository
from app.schemas.auth import (
    AuthTokenResponse,
    LoginRequest,
    LogoutRequest,
    RefreshTokenRequest,
    RegisterRequest,
    RegisteredDeviceResponse,
    UserResponse,
)
from app.schemas.common import MessageResponse
from app.services.auth_service import AuthService

router = APIRouter(prefix="/auth", tags=["Authentication"])


@router.post(
    "/register",
    response_model=AuthTokenResponse,
    status_code=status.HTTP_201_CREATED,
    summary="Register initial business owner account",
    description=(
        "Creates the business owner account when self-registration is enabled and within "
        "MAX_OWNER_ACCOUNTS. Optionally registers the client device and returns access + refresh tokens."
    ),
)
def register(
    payload: RegisterRequest,
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> AuthTokenResponse:
    return AuthService(db, settings).register(payload)


@router.post(
    "/login",
    response_model=AuthTokenResponse,
    summary="Authenticate business owner",
    description="Authenticates the owner via email and password, registers/updates device info, and issues tokens.",
)
def login(
    payload: LoginRequest,
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> AuthTokenResponse:
    return AuthService(db, settings).login(payload)


@router.post(
    "/refresh",
    response_model=AuthTokenResponse,
    summary="Rotate refresh token and issue new access token",
    description="Validates an active refresh token, revokes it, and issues a rotated refresh token pair.",
)
def refresh_tokens(
    payload: RefreshTokenRequest,
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> AuthTokenResponse:
    return AuthService(db, settings).refresh(payload)


@router.get(
    "/me",
    response_model=UserResponse,
    summary="Get authenticated owner profile",
    description="Returns the currently authenticated owner account details.",
)
def get_me(current_user: User = Depends(get_current_user)) -> UserResponse:
    return AuthService.to_user_response(current_user)


@router.post(
    "/logout",
    response_model=MessageResponse,
    summary="Logout current device or all devices",
    description="Revokes the provided refresh token (or all refresh sessions when revoke_all_devices=true).",
)
def logout(
    payload: LogoutRequest = Body(default_factory=LogoutRequest),
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> MessageResponse:
    AuthService(db, settings).logout(current_user, payload)
    return MessageResponse(message="Logged out successfully.")


@router.get(
    "/devices",
    response_model=list[RegisteredDeviceResponse],
    summary="List registered owner devices",
    description="Lists devices registered under the authenticated owner account.",
)
def list_devices(
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
) -> list[RegisteredDeviceResponse]:
    devices = SessionRepository(db).list_devices_for_owner(current_user.id)
    return [RegisteredDeviceResponse.model_validate(item) for item in devices]
