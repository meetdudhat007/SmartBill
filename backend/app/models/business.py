import uuid

from sqlalchemy import Boolean, ForeignKey, String, Text
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base, TimestampMixin, UUIDPrimaryKeyMixin


class Business(UUIDPrimaryKeyMixin, TimestampMixin, Base):
    """Single business profile owned by an owner account."""

    __tablename__ = "businesses"

    owner_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("users.id", ondelete="CASCADE"),
        unique=True,
        index=True,
        nullable=False,
    )
    # Basic Information
    business_name: Mapped[str] = mapped_column(String(200), nullable=False)
    legal_name: Mapped[str | None] = mapped_column(String(200), nullable=True)
    owner_name: Mapped[str] = mapped_column(String(150), nullable=False)
    phone: Mapped[str] = mapped_column(String(30), nullable=False)
    alternate_phone: Mapped[str | None] = mapped_column(String(30), nullable=True)
    email: Mapped[str] = mapped_column(String(255), nullable=False)
    business_type: Mapped[str | None] = mapped_column(String(100), nullable=True)
    description: Mapped[str | None] = mapped_column(Text, nullable=True)
    logo_path: Mapped[str | None] = mapped_column(String(500), nullable=True)

    # Address Information
    address: Mapped[str] = mapped_column(Text, nullable=False)
    address_line_1: Mapped[str | None] = mapped_column(String(255), nullable=True)
    address_line_2: Mapped[str | None] = mapped_column(String(255), nullable=True)
    city: Mapped[str | None] = mapped_column(String(100), nullable=True)
    state: Mapped[str | None] = mapped_column(String(100), nullable=True)
    pin_code: Mapped[str | None] = mapped_column(String(12), nullable=True)
    country: Mapped[str] = mapped_column(String(100), default="India", nullable=False)

    # GST Information
    is_gst_registered: Mapped[bool] = mapped_column(Boolean, default=False, nullable=False)
    gstin: Mapped[str | None] = mapped_column(String(15), nullable=True)
    gst_registration_type: Mapped[str | None] = mapped_column(String(80), nullable=True)

    # Bank Information
    bank_name: Mapped[str | None] = mapped_column(String(150), nullable=True)
    bank_account_holder: Mapped[str | None] = mapped_column(String(150), nullable=True)
    bank_account_number: Mapped[str | None] = mapped_column(String(50), nullable=True)
    bank_ifsc_code: Mapped[str | None] = mapped_column(String(11), nullable=True)
    bank_branch_name: Mapped[str | None] = mapped_column(String(150), nullable=True)

    # UPI Information
    upi_id: Mapped[str | None] = mapped_column(String(100), nullable=True)
    upi_display_name: Mapped[str | None] = mapped_column(String(120), nullable=True)

    # Invoice Information
    invoice_footer_text: Mapped[str | None] = mapped_column(Text, nullable=True)
    signature_path: Mapped[str | None] = mapped_column(String(500), nullable=True)
    additional_notes: Mapped[str | None] = mapped_column(Text, nullable=True)

    owner: Mapped["User"] = relationship(back_populates="business")
    customers: Mapped[list["Customer"]] = relationship(
        back_populates="business",
        cascade="all, delete-orphan",
    )
    catalog_items: Mapped[list["CatalogItem"]] = relationship(
        back_populates="business",
        cascade="all, delete-orphan",
    )
