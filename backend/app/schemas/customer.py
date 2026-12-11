from datetime import datetime
from typing import Literal
import uuid

from pydantic import BaseModel, ConfigDict, EmailStr, Field, field_validator, model_validator

from app.core.validators import (
    clean_optional_text,
    normalize_and_validate_gstin,
    validate_optional_phone,
    validate_optional_pin_code,
)

CustomerTypeLiteral = Literal["individual", "business"]


class CustomerWriteRequest(BaseModel):
    customer_type: CustomerTypeLiteral = "individual"
    name: str = Field(min_length=2, max_length=200)
    company_name: str | None = Field(default=None, max_length=200)
    phone: str | None = Field(default=None, max_length=30)
    alternate_phone: str | None = Field(default=None, max_length=30)
    email: EmailStr | None = None
    gstin: str | None = Field(default=None, max_length=15)
    billing_address: str | None = Field(default=None, max_length=1000)
    shipping_address: str | None = Field(default=None, max_length=1000)
    city: str | None = Field(default=None, max_length=100)
    state: str | None = Field(default=None, max_length=100)
    pin_code: str | None = Field(default=None, max_length=12)
    country: str = Field(default="India", min_length=2, max_length=100)
    notes: str | None = Field(default=None, max_length=2000)

    @field_validator("name", "country")
    @classmethod
    def _require_non_blank(cls, value: str) -> str:
        stripped = value.strip()
        if not stripped:
            raise ValueError("Field cannot be blank")
        return stripped

    @field_validator("phone", "alternate_phone")
    @classmethod
    def _validate_phone(cls, value: str | None) -> str | None:
        return validate_optional_phone(value)

    @field_validator("email", mode="before")
    @classmethod
    def _normalize_optional_email(cls, value: object) -> object:
        if value is None:
            return None
        if isinstance(value, str):
            stripped = value.strip().lower()
            return stripped or None
        return value

    @field_validator("gstin")
    @classmethod
    def _validate_gstin(cls, value: str | None) -> str | None:
        return normalize_and_validate_gstin(value)

    @field_validator(
        "company_name",
        "billing_address",
        "shipping_address",
        "city",
        "state",
        "notes",
    )
    @classmethod
    def _clean_optional(cls, value: str | None) -> str | None:
        return clean_optional_text(value)

    @model_validator(mode="after")
    def _validate_pin_code(self) -> "CustomerWriteRequest":
        self.pin_code = validate_optional_pin_code(self.pin_code, self.country)
        return self


class CustomerStatusRequest(BaseModel):
    is_active: bool


class CustomerResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    business_id: uuid.UUID
    customer_type: CustomerTypeLiteral
    name: str
    company_name: str | None
    phone: str | None
    alternate_phone: str | None
    email: EmailStr | None
    gstin: str | None
    billing_address: str | None
    shipping_address: str | None
    city: str | None
    state: str | None
    pin_code: str | None
    country: str
    notes: str | None
    is_active: bool
    created_at: datetime
    updated_at: datetime


class CustomerListResponse(BaseModel):
    items: list[CustomerResponse]
    total: int
    page: int
    page_size: int
    total_pages: int
