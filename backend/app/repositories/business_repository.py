import uuid

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.models.business import Business
from app.schemas.business import BusinessProfileUpsertRequest


class BusinessRepository:
    """Data access methods for business profiles."""

    def __init__(self, db: Session) -> None:
        self.db = db

    def get_by_owner_id(self, owner_id: uuid.UUID) -> Business | None:
        stmt = select(Business).where(Business.owner_id == owner_id)
        return self.db.execute(stmt).scalar_one_or_none()

    def create_or_update(
        self,
        *,
        owner_id: uuid.UUID,
        payload: BusinessProfileUpsertRequest,
    ) -> Business:
        existing = self.get_by_owner_id(owner_id)
        data = {
            "business_name": payload.business_name,
            "legal_name": payload.legal_name,
            "owner_name": payload.owner_name,
            "phone": payload.phone,
            "alternate_phone": payload.alternate_phone,
            "email": payload.email,
            "business_type": payload.business_type,
            "description": payload.description,
            "logo_path": payload.logo_path,
            "address": payload.address or "",
            "address_line_1": payload.address_line_1,
            "address_line_2": payload.address_line_2,
            "city": payload.city,
            "state": payload.state,
            "pin_code": payload.pin_code,
            "country": payload.country,
            "is_gst_registered": payload.is_gst_registered,
            "gstin": payload.gstin,
            "gst_registration_type": payload.gst_registration_type,
            "bank_name": payload.bank_name,
            "bank_account_holder": payload.bank_account_holder,
            "bank_account_number": payload.bank_account_number,
            "bank_ifsc_code": payload.bank_ifsc_code,
            "bank_branch_name": payload.bank_branch_name,
            "upi_id": payload.upi_id,
            "upi_display_name": payload.upi_display_name,
            "invoice_footer_text": payload.invoice_footer_text,
            "signature_path": payload.signature_path,
            "additional_notes": payload.additional_notes,
        }

        if existing is None:
            business = Business(owner_id=owner_id, **data)
            self.db.add(business)
            self.db.flush()
            return business

        for field_name, value in data.items():
            setattr(existing, field_name, value)
        self.db.flush()
        return existing
