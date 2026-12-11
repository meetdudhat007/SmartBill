import uuid

from sqlalchemy import func, or_, select
from sqlalchemy.orm import Session

from app.models.customer import Customer
from app.schemas.customer import CustomerWriteRequest


class CustomerRepository:
    """Data access methods for business-scoped customers."""

    def __init__(self, db: Session) -> None:
        self.db = db

    def list_for_business(
        self,
        *,
        business_id: uuid.UUID,
        search: str | None = None,
        customer_type: str | None = None,
        is_active: bool | None = None,
        page: int = 1,
        page_size: int = 25,
    ) -> tuple[list[Customer], int]:
        filters = [Customer.business_id == business_id]

        if customer_type is not None:
            filters.append(Customer.customer_type == customer_type)
        if is_active is not None:
            filters.append(Customer.is_active == is_active)

        if search and search.strip():
            term = f"%{search.strip()}%"
            filters.append(
                or_(
                    Customer.name.ilike(term),
                    Customer.company_name.ilike(term),
                    Customer.phone.ilike(term),
                    Customer.gstin.ilike(term),
                )
            )

        count_stmt = select(func.count()).select_from(Customer).where(*filters)
        total = int(self.db.execute(count_stmt).scalar_one())

        offset = (page - 1) * page_size
        list_stmt = (
            select(Customer)
            .where(*filters)
            .order_by(Customer.is_active.desc(), Customer.updated_at.desc(), Customer.name.asc())
            .offset(offset)
            .limit(page_size)
        )
        items = list(self.db.execute(list_stmt).scalars().all())
        return items, total

    def get_by_id_for_business(
        self,
        *,
        business_id: uuid.UUID,
        customer_id: uuid.UUID,
    ) -> Customer | None:
        stmt = select(Customer).where(
            Customer.business_id == business_id,
            Customer.id == customer_id,
        )
        return self.db.execute(stmt).scalar_one_or_none()

    def get_by_gstin_for_business(
        self,
        *,
        business_id: uuid.UUID,
        gstin: str,
        exclude_customer_id: uuid.UUID | None = None,
    ) -> Customer | None:
        stmt = select(Customer).where(
            Customer.business_id == business_id,
            Customer.gstin == gstin.upper(),
        )
        if exclude_customer_id is not None:
            stmt = stmt.where(Customer.id != exclude_customer_id)
        return self.db.execute(stmt).scalar_one_or_none()

    def create(self, *, business_id: uuid.UUID, payload: CustomerWriteRequest) -> Customer:
        customer = Customer(
            business_id=business_id,
            customer_type=payload.customer_type,
            name=payload.name,
            company_name=payload.company_name,
            phone=payload.phone,
            alternate_phone=payload.alternate_phone,
            email=str(payload.email) if payload.email else None,
            gstin=payload.gstin,
            billing_address=payload.billing_address,
            shipping_address=payload.shipping_address,
            city=payload.city,
            state=payload.state,
            pin_code=payload.pin_code,
            country=payload.country,
            notes=payload.notes,
            is_active=True,
        )
        self.db.add(customer)
        self.db.flush()
        return customer

    def update(self, *, customer: Customer, payload: CustomerWriteRequest) -> Customer:
        customer.customer_type = payload.customer_type
        customer.name = payload.name
        customer.company_name = payload.company_name
        customer.phone = payload.phone
        customer.alternate_phone = payload.alternate_phone
        customer.email = str(payload.email) if payload.email else None
        customer.gstin = payload.gstin
        customer.billing_address = payload.billing_address
        customer.shipping_address = payload.shipping_address
        customer.city = payload.city
        customer.state = payload.state
        customer.pin_code = payload.pin_code
        customer.country = payload.country
        customer.notes = payload.notes
        self.db.flush()
        return customer

    def set_status(self, *, customer: Customer, is_active: bool) -> Customer:
        customer.is_active = is_active
        self.db.flush()
        return customer
