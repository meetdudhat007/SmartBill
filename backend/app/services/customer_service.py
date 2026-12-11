import math
import uuid

from sqlalchemy.orm import Session

from app.core.errors import ConflictException, NotFoundException
from app.models.business import Business
from app.repositories.customer_repository import CustomerRepository
from app.schemas.customer import (
    CustomerListResponse,
    CustomerResponse,
    CustomerStatusRequest,
    CustomerWriteRequest,
)


class CustomerService:
    """Business-scoped customer management service."""

    def __init__(self, db: Session) -> None:
        self.db = db
        self.customers = CustomerRepository(db)

    def list_customers(
        self,
        *,
        business: Business,
        search: str | None = None,
        customer_type: str | None = None,
        is_active: bool | None = None,
        page: int = 1,
        page_size: int = 25,
    ) -> CustomerListResponse:
        items, total = self.customers.list_for_business(
            business_id=business.id,
            search=search,
            customer_type=customer_type,
            is_active=is_active,
            page=page,
            page_size=page_size,
        )
        total_pages = max(1, math.ceil(total / page_size)) if total > 0 else 1
        return CustomerListResponse(
            items=[CustomerResponse.model_validate(item) for item in items],
            total=total,
            page=page,
            page_size=page_size,
            total_pages=total_pages,
        )

    def get_customer(self, *, business: Business, customer_id: uuid.UUID) -> CustomerResponse:
        customer = self.customers.get_by_id_for_business(
            business_id=business.id,
            customer_id=customer_id,
        )
        if customer is None:
            raise NotFoundException(
                message="Customer record was not found for this business.",
                code="CUSTOMER_NOT_FOUND",
            )
        return CustomerResponse.model_validate(customer)

    def create_customer(
        self,
        *,
        business: Business,
        payload: CustomerWriteRequest,
    ) -> CustomerResponse:
        if payload.gstin:
            duplicate = self.customers.get_by_gstin_for_business(
                business_id=business.id,
                gstin=payload.gstin,
            )
            if duplicate is not None:
                raise ConflictException(
                    message=f"A customer ({duplicate.name}) with GSTIN {payload.gstin} already exists.",
                    code="DUPLICATE_CUSTOMER_GSTIN",
                )

        customer = self.customers.create(business_id=business.id, payload=payload)
        self.db.commit()
        self.db.refresh(customer)
        return CustomerResponse.model_validate(customer)

    def update_customer(
        self,
        *,
        business: Business,
        customer_id: uuid.UUID,
        payload: CustomerWriteRequest,
    ) -> CustomerResponse:
        customer = self.customers.get_by_id_for_business(
            business_id=business.id,
            customer_id=customer_id,
        )
        if customer is None:
            raise NotFoundException(
                message="Customer record was not found for this business.",
                code="CUSTOMER_NOT_FOUND",
            )

        if payload.gstin:
            duplicate = self.customers.get_by_gstin_for_business(
                business_id=business.id,
                gstin=payload.gstin,
                exclude_customer_id=customer.id,
            )
            if duplicate is not None:
                raise ConflictException(
                    message=f"Another customer ({duplicate.name}) already uses GSTIN {payload.gstin}.",
                    code="DUPLICATE_CUSTOMER_GSTIN",
                )

        updated = self.customers.update(customer=customer, payload=payload)
        self.db.commit()
        self.db.refresh(updated)
        return CustomerResponse.model_validate(updated)

    def update_customer_status(
        self,
        *,
        business: Business,
        customer_id: uuid.UUID,
        payload: CustomerStatusRequest,
    ) -> CustomerResponse:
        customer = self.customers.get_by_id_for_business(
            business_id=business.id,
            customer_id=customer_id,
        )
        if customer is None:
            raise NotFoundException(
                message="Customer record was not found for this business.",
                code="CUSTOMER_NOT_FOUND",
            )

        updated = self.customers.set_status(customer=customer, is_active=payload.is_active)
        self.db.commit()
        self.db.refresh(updated)
        return CustomerResponse.model_validate(updated)
