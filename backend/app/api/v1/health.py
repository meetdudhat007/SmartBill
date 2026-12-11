from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from app.core.config import Settings, get_settings
from app.core.security import utc_now
from app.db.session import check_database_health, get_db
from app.schemas.common import HealthResponse

router = APIRouter(tags=["Health"])


def build_health_response(db: Session, settings: Settings) -> HealthResponse:
    try:
        db_ok = check_database_health(db)
    except SQLAlchemyError as exc:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail={
                "code": "DATABASE_UNAVAILABLE",
                "message": "PostgreSQL health check failed.",
                "details": None,
            },
        ) from exc

    if not db_ok:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail={
                "code": "DATABASE_UNHEALTHY",
                "message": "PostgreSQL did not respond as expected.",
                "details": None,
            },
        )

    return HealthResponse(
        status="ok",
        service=settings.app_name,
        version=settings.app_version,
        environment=settings.app_env,
        database="connected",
        timestamp=utc_now(),
    )


@router.get(
    "/health",
    response_model=HealthResponse,
    summary="Service health check",
    description="Checks API availability and PostgreSQL database connectivity.",
)
def health_check(
    db: Session = Depends(get_db),
    settings: Settings = Depends(get_settings),
) -> HealthResponse:
    return build_health_response(db, settings)
