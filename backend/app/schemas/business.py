from datetime import datetime
import uuid

from pydantic import BaseModel, ConfigDict, EmailStr, Field, field_validator, model_validator

from app.core.validators import (
    clean_optional_text,
    normalize_and_validate_gstin,
    normalize_and_validate_ifsc,
    validate_optional_phone,
    validate_optional_pin_code,
    validate_optional_upi_id,
)


class BusinessProfileUpsertRequest(BaseModel):
    business_name: str = Field(min_length=2, max_length=200)
    legal_name: str | None = Field(default=None, max_length=200)
    owner_name: str = Field(min_length=2, max_length=150)
    phone: str = Field(min_length=7, max_length=30)
    alternate_phone: str | None = Field(default=None, max_length=30)
    email: EmailStr
    business_type: str | None = Field(default=None, max_length=100)
    description: str | None = Field(default=None, max_length=2000)
    logo_path: str | None = Field(default=None, max_length=500)

    # Address fields (supports either legacy single `address` or structured address lines)
    address: str | None = Field(default=None, max_length=1000)
    address_line_1: str | None = Field(default=None, max_length=255)
    address_line_2: str | None = Field(default=None, max_length=255)
    city: str | None = Field(default=None, max_length=100)
    state: str | None = Field(default=None, max_length=100)
    pin_code: str | None = Field(default=None, max_length=12)
    country: str = Field(default="India", min_length=2, max_length=100)

    # GST Information
    is_gst_registered: bool = False
    gstin: str | None = Field(default=None, max_length=15)
    gst_registration_type: str | None = Field(default=None, max_length=80)

    # Bank Information
    bank_name: str | None = Field(default=None, max_length=150)
    bank_account_holder: str | None = Field(default=None, max_length=150)
    bank_account_number: str | None = Field(default=None, max_length=50)
    bank_ifsc_code: str | None = Field(default=None, max_length=11)
    bank_branch_name: str | None = Field(default=None, max_length=150)

    # UPI Information
    upi_id: str | None = Field(default=None, max_length=100)
    upi_display_name: str | None = Field(default=None, max_length=120)

    # Invoice Information
    invoice_footer_text: str | None = Field(default=None, max_length=1000)
    signature_path: str | None = Field(default=None, max_length=500)
    additional_notes: str | None = Field(default=None, max_length=2000)

    @field_validator("business_name", "owner_name", "country")
    @classmethod
    def _require_non_blank(cls, value: str) -> str:
        stripped = value.strip()
        if not stripped:
            raise ValueError("Field cannot be blank")
        return stripped

    @field_validator("phone")
    @classmethod
    def _validate_primary_phone(cls, value: str) -> str:
        validated = validate_optional_phone(value)
        if validated is None:
            raise ValueError("Phone number is required")
        return validated

    @field_validator("alternate_phone")
    @classmethod
    def _validate_alt_phone(cls, value: str | None) -> str | None:
        return validate_optional_phone(value)

    @field_validator("email")
    @classmethod
    def _normalize_email(cls, value: EmailStr) -> str:
        return str(value).strip().lower()

    @field_validator("gstin")
    @classmethod
    def _validate_gstin(cls, value: str | None) -> str | None:
        return normalize_and_validate_gstin(value)

    @field_validator("bank_ifsc_code")
    @classmethod
    def _validate_ifsc(cls, value: str | None) -> str | None:
        return normalize_and_validate_ifsc(value)

    @field_validator("upi_id")
    @classmethod
    def _validate_upi(cls, value: str | None) -> str | None:
        return validate_optional_upi_id(value)

    @field_validator(
        "legal_name",
        "business_type",
        "description",
        "logo_path",
        "address",
        "address_line_1",
        "address_line_2",
        "city",
        "state",
        "gst_registration_type",
        "bank_name",
        "bank_account_holder",
        "bank_account_number",
        "bank_branch_name",
        "upi_display_name",
        "invoice_footer_text",
        "signature_path",
        "additional_notes",
    )
    @classmethod
    def _clean_optional(cls, value: str | None) -> str | None:
        return clean_optional_text(value)

    @model_validator(mode="after")
    def _validate_cross_fields(self) -> "BusinessProfileUpsertRequest":
        self.pin_code = validate_optional_pin_code(self.pin_code, self.country)

        # Derive formatted address from structured fields if `address` is omitted, or keep provided address
        if not self.address:
            parts = [
                p
                for p in (
                    self.address_line_1,
                    self.address_line_2,
                    self.city,
                    self.state,
                    self.pin_code,
                    self.country,
                )
                if p
            ]
            if parts:
                self.address = ", ".join(parts)

        if not self.address or len(self.address) < 4:
            raise ValueError("Provide a business address (at least 4 characters)")

        if not self.address_line_1 and self.address:
            self.address_line_1 = self.address[:255]

        # If GSTIN is provided without toggling `is_gst_registered`, mark registered automatically;
        # if explicitly GST registered, require GSTIN.
        if self.gstin and not self.is_gst_registered:
            self.is_gst_registered = True
        if self.is_gst_registered and not self.gstin:
            raise ValueError("GSTIN is required when GST registration is enabled")

        if self.bank_account_number:
            cleaned_acc = self.bank_account_number.replace(" ", "")
            if not cleaned_acc.isalnum() or len(cleaned_acc) < 6:
                raise ValueError("Bank account number must be at least 6 alphanumeric characters")
            self.bank_account_number = cleaned_acc

        return self


class BusinessProfileResponse(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    owner_id: uuid.UUID
    business_name: str
    legal_name: str | None
    owner_name: str
    phone: str
    alternate_phone: str | None
    email: EmailStr
    business_type: str | None
    description: str | None
    logo_path: str | None

    address: str
    address_line_1: str | None
    address_line_2: str | None
    city: str | None
    state: str | None
    pin_code: str | None
    country: str

    is_gst_registered: bool
    gstin: str | None
    gst_registration_type: str | None

    bank_name: str | None
    bank_account_holder: str | None
    bank_account_number: str | None
    bank_ifsc_code: str | None
    bank_branch_name: str | None

    upi_id: str | None
    upi_display_name: str | None

    invoice_footer_text: str | None
    signature_path: str | None
    additional_notes: str | None

    created_at: datetime
    updated_at: datetime
