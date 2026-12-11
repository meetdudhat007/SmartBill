from datetime import datetime
import uuid

from sqlalchemy import select, update
from sqlalchemy.orm import Session

from app.core.security import utc_now
from app.models.device import RegisteredDevice
from app.models.refresh_session import RefreshSession


class SessionRepository:
    """Data access methods for registered devices and refresh token sessions."""

    def __init__(self, db: Session) -> None:
        self.db = db

    def upsert_device(
        self,
        *,
        owner_id: uuid.UUID,
        device_uuid: uuid.UUID,
        device_name: str,
        platform: str,
        app_version: str,
    ) -> RegisteredDevice:
        stmt = select(RegisteredDevice).where(
            RegisteredDevice.owner_id == owner_id,
            RegisteredDevice.device_uuid == device_uuid,
        )
        device = self.db.execute(stmt).scalar_one_or_none()
        now = utc_now()
        if device is None:
            device = RegisteredDevice(
                owner_id=owner_id,
                device_uuid=device_uuid,
                device_name=device_name,
                platform=platform,
                app_version=app_version,
                last_seen_at=now,
            )
            self.db.add(device)
            self.db.flush()
            return device

        device.device_name = device_name
        device.platform = platform
        device.app_version = app_version
        device.last_seen_at = now
        self.db.flush()
        return device

    def create_refresh_session(
        self,
        *,
        user_id: uuid.UUID,
        device_id: uuid.UUID | None,
        token_hash: str,
        expires_at: datetime,
    ) -> RefreshSession:
        session = RefreshSession(
            user_id=user_id,
            device_id=device_id,
            token_hash=token_hash,
            expires_at=expires_at,
        )
        self.db.add(session)
        self.db.flush()
        return session

    def get_active_session_by_hash(self, token_hash: str) -> RefreshSession | None:
        now = utc_now()
        stmt = select(RefreshSession).where(
            RefreshSession.token_hash == token_hash,
            RefreshSession.revoked_at.is_(None),
            RefreshSession.expires_at > now,
        )
        return self.db.execute(stmt).scalar_one_or_none()

    def revoke_session_by_hash(self, user_id: uuid.UUID, token_hash: str) -> bool:
        now = utc_now()
        stmt = (
            update(RefreshSession)
            .where(
                RefreshSession.user_id == user_id,
                RefreshSession.token_hash == token_hash,
                RefreshSession.revoked_at.is_(None),
            )
            .values(revoked_at=now)
        )
        result = self.db.execute(stmt)
        return (result.rowcount or 0) > 0

    def revoke_all_user_sessions(self, user_id: uuid.UUID) -> int:
        now = utc_now()
        stmt = (
            update(RefreshSession)
            .where(
                RefreshSession.user_id == user_id,
                RefreshSession.revoked_at.is_(None),
            )
            .values(revoked_at=now)
        )
        result = self.db.execute(stmt)
        return int(result.rowcount or 0)

    def list_devices_for_owner(self, owner_id: uuid.UUID) -> list[RegisteredDevice]:
        stmt = (
            select(RegisteredDevice)
            .where(RegisteredDevice.owner_id == owner_id)
            .order_by(RegisteredDevice.last_seen_at.desc())
        )
        return list(self.db.execute(stmt).scalars().all())
