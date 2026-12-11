from sqlalchemy.orm import Session

from app.core.errors import NotFoundException
from app.models.user import User
from app.repositories.business_repository import BusinessRepository
from app.schemas.business import BusinessProfileResponse, BusinessProfileUpsertRequest


class BusinessService:
    """Business profile setup and retrieval service."""

    def __init__(self, db: Session) -> None:
        self.db = db
        self.businesses = BusinessRepository(db)

    def get_owner_business(self, owner: User) -> BusinessProfileResponse:
        business = self.businesses.get_by_owner_id(owner.id)
        if business is None:
            raise NotFoundException(
                message="Business profile has not been set up yet.",
                code="BUSINESS_NOT_FOUND",
            )
        return BusinessProfileResponse.model_validate(business)

    def upsert_owner_business(
        self,
        owner: User,
        payload: BusinessProfileUpsertRequest,
    ) -> BusinessProfileResponse:
        business = self.businesses.create_or_update(
            owner_id=owner.id,
            payload=payload,
        )
        self.db.commit()
        self.db.refresh(business)
        return BusinessProfileResponse.model_validate(business)
