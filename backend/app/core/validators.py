import re

GSTIN_PATTERN = re.compile(r"^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$")
INDIA_PIN_PATTERN = re.compile(r"^[1-9][0-9]{5}$")
IFSC_PATTERN = re.compile(r"^[A-Z]{4}0[A-Z0-9]{6}$")
UPI_ID_PATTERN = re.compile(r"^[a-zA-Z0-9._-]{2,64}@[a-zA-Z0-9.-]{2,64}$")
PHONE_PATTERN = re.compile(r"^\+?[0-9][0-9\s\-()]{5,24}$")
HSN_PATTERN = re.compile(r"^[0-9]{4,8}$")
SAC_PATTERN = re.compile(r"^[0-9]{4,6}$")


def clean_optional_text(value: str | None) -> str | None:
    """Trim optional string and normalize blank values to None."""
    if value is None:
        return None
    stripped = value.strip()
    return stripped or None


def normalize_and_validate_gstin(value: str | None) -> str | None:
    """Normalize GSTIN to uppercase and validate standard 15-character format."""
    cleaned = clean_optional_text(value)
    if cleaned is None:
        return None
    normalized = cleaned.upper()
    if not GSTIN_PATTERN.match(normalized):
        raise ValueError("Invalid GSTIN format (expected 15-character GSTIN, e.g. 24AABCP1234A1Z5)")
    return normalized


def validate_optional_pin_code(value: str | None, country: str | None = "India") -> str | None:
    """Validate 6-digit Indian PIN code when country is India (or unspecified)."""
    cleaned = clean_optional_text(value)
    if cleaned is None:
        return None
    country_norm = (country or "India").strip().lower()
    if country_norm in {"india", "in"} and not INDIA_PIN_PATTERN.match(cleaned):
        raise ValueError("Invalid Indian PIN code (expected 6 digits, not starting with 0)")
    return cleaned


def normalize_and_validate_ifsc(value: str | None) -> str | None:
    """Normalize IFSC to uppercase and validate 11-character Indian IFSC format."""
    cleaned = clean_optional_text(value)
    if cleaned is None:
        return None
    normalized = cleaned.upper()
    if not IFSC_PATTERN.match(normalized):
        raise ValueError("Invalid IFSC code format (expected 11 characters, e.g. SBIN0001234)")
    return normalized


def validate_optional_upi_id(value: str | None) -> str | None:
    """Validate UPI ID format (handle@bank)."""
    cleaned = clean_optional_text(value)
    if cleaned is None:
        return None
    if not UPI_ID_PATTERN.match(cleaned):
        raise ValueError("Invalid UPI ID format (expected handle@provider)")
    return cleaned


def validate_optional_phone(value: str | None) -> str | None:
    """Validate phone number flexibly across international and Indian formats."""
    cleaned = clean_optional_text(value)
    if cleaned is None:
        return None
    digits_only = re.sub(r"\D", "", cleaned)
    if not PHONE_PATTERN.match(cleaned) or len(digits_only) < 7 or len(digits_only) > 15:
        raise ValueError("Invalid phone number (expected 7 to 15 digits)")
    return cleaned
