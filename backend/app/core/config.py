from functools import lru_cache
from typing import Literal

from pydantic import Field, field_validator, model_validator
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Application configuration loaded from environment variables."""

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
        case_sensitive=False,
    )

    app_name: str = "SmartBill"
    app_env: Literal["development", "staging", "production", "test"] = "development"
    app_version: str = "0.1.0"
    debug: bool = False

    database_url: str = Field(
        default="postgresql+psycopg://smartbill_user:change_me_local_dev_password@localhost:5432/smartbill_dev"
    )
    test_database_url: str = Field(
        default="postgresql+psycopg://smartbill_user:change_me_local_dev_password@localhost:5432/smartbill_test"
    )

    cors_origins: str = "http://localhost:3000,http://localhost:8080"

    jwt_secret_key: str = Field(
        default="dev-only-insecure-secret-replace-in-env-min-32-chars",
        min_length=32,
    )
    jwt_algorithm: str = "HS256"
    access_token_expire_minutes: int = 30
    refresh_token_expire_days: int = 30

    allow_self_registration: bool = True
    max_owner_accounts: int = 1

    @field_validator("cors_origins")
    @classmethod
    def _normalize_cors(cls, value: str) -> str:
        return value.strip()

    @model_validator(mode="after")
    def _validate_production_security(self) -> "Settings":
        insecure_prefixes = ("dev-only", "dev_only", "replace_with")
        if self.app_env == "production" and self.jwt_secret_key.startswith(insecure_prefixes):
            raise ValueError("JWT_SECRET_KEY must be replaced with a secure secret in production.")
        return self

    @property
    def cors_origin_list(self) -> list[str]:
        if not self.cors_origins:
            return []
        return [origin.strip() for origin in self.cors_origins.split(",") if origin.strip()]


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    """Return cached application settings instance."""
    return Settings()
