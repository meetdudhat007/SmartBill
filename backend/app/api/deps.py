import uuid

from fastapi import Depends
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
import jwt
from sqlalchemy.orm import Session

from app.core.config import Settings, get_settings
from app.core.errors import NotFoundException, UnauthorizedException
from app.core.security import decode_access_token
from app.db.session import get_db
from app.models.business import Business
from app.models.user import User
from app.repositories.business_repository import BusinessRepository
from app.repositories.user_repository import UserRepository

bearer_scheme = HTTPBearer(auto_error=False)


def get_current_user(
    credentials: HTTPAuthorizationCredentials | None = Depends(bearer_scheme),
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> User:
    """Validate Bearer JWT access token and return the active owner account."""
    if credentials is None or credentials.scheme.lower() != "bearer":
        raise UnauthorizedException(
            message="Missing or invalid Authorization header.",
            code="MISSING_CREDENTIALS",
        )

    try:
        payload = decode_access_token(credentials.credentials, settings)
        user_id = uuid.UUID(str(payload["sub"]))
    except (jwt.InvalidTokenError, ValueError, KeyError) as exc:
        raise UnauthorizedException(
            message="Access token is invalid or expired.",
            code="INVALID_ACCESS_TOKEN",
        ) from exc

    user = UserRepository(db).get_by_id(user_id)
    if user is None or not user.is_active:
        raise UnauthorizedException(
            message="Authenticated user no longer exists or is inactive.",
            code="USER_UNAVAILABLE",
        )
    return user


def get_owner_business(
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
) -> Business:
    """Resolve the authenticated owner's single business; never trust client-supplied business IDs."""
    business = BusinessRepository(db).get_by_owner_id(current_user.id)
    if business is None:
        raise NotFoundException(
            message="Business profile must be created before managing business records.",
            code="BUSINESS_NOT_FOUND",
        )
    return business
