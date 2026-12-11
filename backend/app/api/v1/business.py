from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.api.deps import get_current_user
from app.db.session import get_db
from app.models.user import User
from app.schemas.business import BusinessProfileResponse, BusinessProfileUpsertRequest
from app.services.business_service import BusinessService

router = APIRouter(prefix="/business", tags=["Business Profile"])


@router.get(
    "/profile",
    response_model=BusinessProfileResponse,
    summary="Get owner business profile",
    description="Returns the complete business profile configured for the authenticated owner.",
)
@router.get(
    "",
    response_model=BusinessProfileResponse,
    include_in_schema=False,
)
def get_business_profile(
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
) -> BusinessProfileResponse:
    return BusinessService(db).get_owner_business(current_user)


@router.put(
    "/profile",
    response_model=BusinessProfileResponse,
    summary="Create or update owner business profile",
    description="Persists the complete business profile for the authenticated owner account.",
)
@router.put(
    "",
    response_model=BusinessProfileResponse,
    include_in_schema=False,
)
def upsert_business_profile(
    payload: BusinessProfileUpsertRequest,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db),
) -> BusinessProfileResponse:
    return BusinessService(db).upsert_owner_business(current_user, payload)
