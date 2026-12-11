from fastapi import Depends, FastAPI, HTTPException, Request
from fastapi.encoders import jsonable_encoder
from fastapi.exceptions import RequestValidationError
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from app.api.v1.health import build_health_response
from app.api.v1.router import api_v1_router
from app.core.config import Settings, get_settings
from app.core.errors import AppException
from app.db.session import get_db
from app.schemas.common import ErrorDetail, ErrorResponse, HealthResponse


def create_app() -> FastAPI:
    """Create and configure the FastAPI application instance."""
    settings = get_settings()

    application = FastAPI(
        title=f"{settings.app_name} API",
        version=settings.app_version,
        description=(
            "SmartBill Phase 1 Backend API — Owner authentication, device registration, "
            "business profile foundation, and PostgreSQL health monitoring."
        ),
        docs_url="/docs",
        redoc_url="/redoc",
        openapi_url="/openapi.json",
    )

    if settings.cors_origin_list:
        application.add_middleware(
            CORSMiddleware,
            allow_origins=settings.cors_origin_list,
            allow_credentials=True,
            allow_methods=["*"],
            allow_headers=["*"],
        )

    @application.exception_handler(AppException)
    async def app_exception_handler(_: Request, exc: AppException) -> JSONResponse:
        payload = ErrorResponse(
            error=ErrorDetail(
                code=exc.code,
                message=exc.message,
                details=exc.details,
            )
        )
        return JSONResponse(status_code=exc.status_code, content=payload.model_dump())

    @application.exception_handler(HTTPException)
    async def http_exception_handler(_: Request, exc: HTTPException) -> JSONResponse:
        if isinstance(exc.detail, dict) and "code" in exc.detail and "message" in exc.detail:
            detail = ErrorDetail(
                code=str(exc.detail["code"]),
                message=str(exc.detail["message"]),
                details=exc.detail.get("details"),
            )
        else:
            detail = ErrorDetail(
                code="HTTP_ERROR",
                message=str(exc.detail),
                details=None,
            )
        return JSONResponse(
            status_code=exc.status_code,
            content=ErrorResponse(error=detail).model_dump(),
        )

    @application.exception_handler(RequestValidationError)
    async def validation_exception_handler(_: Request, exc: RequestValidationError) -> JSONResponse:
        detail = ErrorDetail(
            code="VALIDATION_ERROR",
            message="Request validation failed.",
            details={"errors": jsonable_encoder(exc.errors())},
        )
        return JSONResponse(status_code=422, content=ErrorResponse(error=detail).model_dump())

    @application.get(
        "/health",
        response_model=HealthResponse,
        tags=["Health"],
        summary="Root health check",
        description="Checks API and PostgreSQL database connectivity.",
    )
    def root_health(
        db: Session = Depends(get_db),
        app_settings: Settings = Depends(get_settings),
    ) -> HealthResponse:
        return build_health_response(db, app_settings)

    application.include_router(api_v1_router)
    return application


app = create_app()
