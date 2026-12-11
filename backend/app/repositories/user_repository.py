import uuid

from sqlalchemy import func, select
from sqlalchemy.orm import Session, joinedload

from app.models.user import User


class UserRepository:
    """Data access methods for owner accounts."""

    def __init__(self, db: Session) -> None:
        self.db = db

    def count_users(self) -> int:
        stmt = select(func.count()).select_from(User)
        return int(self.db.execute(stmt).scalar_one())

    def get_by_id(self, user_id: uuid.UUID) -> User | None:
        stmt = select(User).options(joinedload(User.business)).where(User.id == user_id)
        return self.db.execute(stmt).scalar_one_or_none()

    def get_by_email(self, email: str) -> User | None:
        stmt = select(User).options(joinedload(User.business)).where(User.email == email.lower())
        return self.db.execute(stmt).scalar_one_or_none()

    def create(
        self,
        *,
        email: str,
        full_name: str,
        phone: str | None,
        password_hash: str,
    ) -> User:
        user = User(
            email=email.lower(),
            full_name=full_name,
            phone=phone,
            password_hash=password_hash,
            is_active=True,
        )
        self.db.add(user)
        self.db.flush()
        return user
