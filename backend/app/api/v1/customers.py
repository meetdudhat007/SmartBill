import uuid

from fastapi import APIRouter, Depends, Query, status
from sqlalchemy.orm import Session

from app.api.deps import get_owner_business
from app.db.session import get_db
from app.models.business import Business
from app.schemas.customer import (
    CustomerListResponse,
    CustomerResponse,
    CustomerStatusRequest,
    CustomerTypeLiteral,
    CustomerWriteRequest,
)
from app.services.customer_service import CustomerService

router = APIRouter(prefix="/customers", tags=["Customers"])


@router.get(
    "",
    response_model=CustomerListResponse,
    summary="List customers for the owner's business",
    description="Supports search by name/phone/GSTIN, filtering by type and active status, and pagination.",
)
def list_customers(
    search: str | None = Query(default=None, max_length=120),
    customer_type: CustomerTypeLiteral | None = Query(default=None),
    is_active: bool | None = Query(default=None),
    page: int = Query(default=1, ge=1),
    page_size: int = Query(default=25, ge=1, le=100),
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CustomerListResponse:
    return CustomerService(db).list_customers(
        business=business,
        search=search,
        customer_type=customer_type,
        is_active=is_active,
        page=page,
        page_size=page_size,
    )


@router.post(
    "",
    response_model=CustomerResponse,
    status_code=status.HTTP_201_CREATED,
    summary="Create a new customer",
    description="Creates a customer record associated with the authenticated owner's business.",
)
def create_customer(
    payload: CustomerWriteRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CustomerResponse:
    return CustomerService(db).create_customer(business=business, payload=payload)


@router.get(
    "/{customer_id}",
    response_model=CustomerResponse,
    summary="Get customer details",
)
def get_customer(
    customer_id: uuid.UUID,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CustomerResponse:
    return CustomerService(db).get_customer(business=business, customer_id=customer_id)


@router.put(
    "/{customer_id}",
    response_model=CustomerResponse,
    summary="Update an existing customer",
    description="Updates customer details while preserving the customer UUID.",
)
def update_customer(
    customer_id: uuid.UUID,
    payload: CustomerWriteRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CustomerResponse:
    return CustomerService(db).update_customer(
        business=business,
        customer_id=customer_id,
        payload=payload,
    )


@router.patch(
    "/{customer_id}/status",
    response_model=CustomerResponse,
    summary="Activate or deactivate a customer",
    description="Soft-activates or soft-deactivates a customer without deleting historical records.",
)
def update_customer_status(
    customer_id: uuid.UUID,
    payload: CustomerStatusRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CustomerResponse:
    return CustomerService(db).update_customer_status(
        business=business,
        customer_id=customer_id,
        payload=payload,
    )
