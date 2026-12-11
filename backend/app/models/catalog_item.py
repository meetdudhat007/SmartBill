from decimal import Decimal
import uuid

from sqlalchemy import Boolean, CheckConstraint, ForeignKey, Index, Numeric, String, Text, text
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base, TimestampMixin, UUIDPrimaryKeyMixin


class CatalogItem(UUIDPrimaryKeyMixin, TimestampMixin, Base):
    """Product or service catalog entry scoped to a single business."""

    __tablename__ = "catalog_items"
    __table_args__ = (
        CheckConstraint(
            "item_type IN ('product', 'service')",
            name="ck_catalog_items_item_type",
        ),
        CheckConstraint(
            "selling_price >= 0",
            name="ck_catalog_items_non_negative_price",
        ),
        Index(
            "uq_catalog_items_business_sku",
            "business_id",
            "sku",
            unique=True,
            postgresql_where=text("sku IS NOT NULL"),
        ),
    )

    business_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("businesses.id", ondelete="CASCADE"),
        index=True,
        nullable=False,
    )
    item_type: Mapped[str] = mapped_column(String(20), default="product", nullable=False)
    name: Mapped[str] = mapped_column(String(200), index=True, nullable=False)
    description: Mapped[str | None] = mapped_column(Text, nullable=True)
    sku: Mapped[str | None] = mapped_column(String(64), index=True, nullable=True)
    category: Mapped[str | None] = mapped_column(String(100), index=True, nullable=True)
    unit: Mapped[str] = mapped_column(String(40), default="piece", nullable=False)
    selling_price: Mapped[Decimal] = mapped_column(Numeric(12, 2), nullable=False)
    hsn_code: Mapped[str | None] = mapped_column(String(16), nullable=True)
    sac_code: Mapped[str | None] = mapped_column(String(16), nullable=True)
    is_active: Mapped[bool] = mapped_column(Boolean, default=True, index=True, nullable=False)

    business: Mapped["Business"] = relationship(back_populates="catalog_items")
