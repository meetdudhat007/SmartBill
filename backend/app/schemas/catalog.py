from datetime import datetime
from decimal import Decimal, InvalidOperation
from typing import Annotated, Literal
import uuid

from pydantic import (
    BaseModel,
    ConfigDict,
    Field,
    PlainSerializer,
    field_validator,
)

from app.core.validators import HSN_PATTERN, SAC_PATTERN, clean_optional_text

CatalogItemTypeLiteral = Literal["product", "service"]

DecimalMoney = Annotated[
    Decimal,
    PlainSerializer(lambda v: f"{v:.2f}", return_type=str, when_used="json"),
]

ALLOWED_UNITS = (
    "piece",
    "kg",
    "gram",
    "litre",
    "millilitre",
    "metre",
    "box",
    "packet",
    "hour",
    "day",
    "service",
    "other",
)


class CatalogItemWriteRequest(BaseModel):
    item_type: CatalogItemTypeLiteral = "product"
    name: str = Field(min_length=2, max_length=200)
    description: str | None = Field(default=None, max_length=2000)
    sku: str | None = Field(default=None, max_length=64)
    category: str | None = Field(default=None, max_length=100)
    unit: str = Field(default="piece", min_length=1, max_length=40)
    selling_price: Decimal = Field(max_digits=12, decimal_places=2)
    hsn_code: str | None = Field(default=None, max_length=16)
    sac_code: str | None = Field(default=None, max_length=16)

    @field_validator("name")
    @classmethod
    def _validate_name(cls, value: str) -> str:
        stripped = value.strip()
        if len(stripped) < 2:
            raise ValueError("Item name must be at least 2 characters")
        return stripped

    @field_validator("sku")
    @classmethod
    def _normalize_sku(cls, value: str | None) -> str | None:
        cleaned = clean_optional_text(value)
        if cleaned is None:
            return None
        normalized = cleaned.upper()
        if len(normalized) < 2:
            raise ValueError("SKU must be at least 2 characters when provided")
        return normalized

    @field_validator("description", "category")
    @classmethod
    def _clean_optional(cls, value: str | None) -> str | None:
        return clean_optional_text(value)

    @field_validator("unit")
    @classmethod
    def _validate_unit(cls, value: str) -> str:
        cleaned = value.strip().lower()
        if not cleaned:
            raise ValueError("Unit of measurement is required")
        return cleaned

    @field_validator("selling_price", mode="before")
    @classmethod
    def _validate_price(cls, value: object) -> Decimal:
        if isinstance(value, float):
            raise ValueError("Price must be sent as a decimal string or integer, not binary float")
        try:
            dec = Decimal(str(value).strip())
        except (InvalidOperation, ValueError) as exc:
            raise ValueError("Invalid decimal selling price") from exc
        if dec < Decimal("0"):
            raise ValueError("Selling price must be non-negative")
        if dec.as_tuple().exponent < -2:
            raise ValueError("Selling price supports at most 2 decimal places")
        return dec.quantize(Decimal("0.01"))

    @field_validator("hsn_code")
    @classmethod
    def _validate_hsn(cls, value: str | None) -> str | None:
        cleaned = clean_optional_text(value)
        if cleaned is None:
            return None
        if not HSN_PATTERN.match(cleaned):
            raise ValueError("HSN code must be 4 to 8 digits")
        return cleaned

    @field_validator("sac_code")
    @classmethod
    def _validate_sac(cls, value: str | None) -> str | None:
        cleaned = clean_optional_text(value)
        if cleaned is None:
            return None
        if not SAC_PATTERN.match(cleaned):
            raise ValueError("SAC code must be 4 to 6 digits")
        return cleaned


class CatalogItemStatusRequest(BaseModel):
    is_active: bool


class CatalogItemResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    business_id: uuid.UUID
    item_type: CatalogItemTypeLiteral
    name: str
    description: str | None
    sku: str | None
    category: str | None
    unit: str
    selling_price: DecimalMoney
    hsn_code: str | None
    sac_code: str | None
    is_active: bool
    created_at: datetime
    updated_at: datetime


class CatalogListResponse(BaseModel):
    items: list[CatalogItemResponse]
    categories: list[str]
    total: int
    page: int
    page_size: int
    total_pages: int
