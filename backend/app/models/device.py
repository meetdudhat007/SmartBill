from datetime import datetime
import uuid

from sqlalchemy import DateTime, ForeignKey, String, UniqueConstraint
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.core.security import utc_now
from app.db.base import Base, TimestampMixin, UUIDPrimaryKeyMixin


class RegisteredDevice(UUIDPrimaryKeyMixin, TimestampMixin, Base):
    """Registered owner device (Android phone or Windows desktop)."""

    __tablename__ = "registered_devices"
    __table_args__ = (
        UniqueConstraint("owner_id", "device_uuid", name="uq_registered_devices_owner_device_uuid"),
    )

    owner_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        ForeignKey("users.id", ondelete="CASCADE"),
        index=True,
        nullable=False,
    )
    device_uuid: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        index=True,
        nullable=False,
    )
    device_name: Mapped[str] = mapped_column(String(120), nullable=False)
    platform: Mapped[str] = mapped_column(String(30), nullable=False)
    app_version: Mapped[str] = mapped_column(String(30), nullable=False)
    last_seen_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        default=utc_now,
        nullable=False,
    )

    owner: Mapped["User"] = relationship(back_populates="devices")
    refresh_sessions: Mapped[list["RefreshSession"]] = relationship(
        back_populates="device",
    )
