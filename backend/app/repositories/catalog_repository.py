import uuid

from sqlalchemy import func, or_, select
from sqlalchemy.orm import Session

from app.models.catalog_item import CatalogItem
from app.schemas.catalog import CatalogItemWriteRequest


class CatalogRepository:
    """Data access methods for business-scoped product & service catalog items."""

    def __init__(self, db: Session) -> None:
        self.db = db

    def list_for_business(
        self,
        *,
        business_id: uuid.UUID,
        search: str | None = None,
        item_type: str | None = None,
        category: str | None = None,
        is_active: bool | None = None,
        sort_by: str = "name",
        sort_order: str = "asc",
        page: int = 1,
        page_size: int = 25,
    ) -> tuple[list[CatalogItem], int]:
        filters = [CatalogItem.business_id == business_id]

        if item_type is not None:
            filters.append(CatalogItem.item_type == item_type)
        if category is not None and category.strip():
            filters.append(CatalogItem.category == category.strip())
        if is_active is not None:
            filters.append(CatalogItem.is_active == is_active)

        if search and search.strip():
            term = f"%{search.strip()}%"
            filters.append(
                or_(
                    CatalogItem.name.ilike(term),
                    CatalogItem.sku.ilike(term),
                )
            )

        count_stmt = select(func.count()).select_from(CatalogItem).where(*filters)
        total = int(self.db.execute(count_stmt).scalar_one())

        sort_column = (
            CatalogItem.selling_price
            if sort_by == "price"
            else CatalogItem.updated_at
            if sort_by == "updated_at"
            else func.lower(CatalogItem.name)
        )
        order_expr = sort_column.desc() if sort_order == "desc" else sort_column.asc()

        offset = (page - 1) * page_size
        list_stmt = (
            select(CatalogItem)
            .where(*filters)
            .order_by(order_expr, CatalogItem.name.asc())
            .offset(offset)
            .limit(page_size)
        )
        items = list(self.db.execute(list_stmt).scalars().all())
        return items, total

    def list_categories(self, *, business_id: uuid.UUID) -> list[str]:
        stmt = (
            select(CatalogItem.category)
            .where(
                CatalogItem.business_id == business_id,
                CatalogItem.category.is_not(None),
            )
            .distinct()
            .order_by(CatalogItem.category.asc())
        )
        return [row for row in self.db.execute(stmt).scalars().all() if row]

    def get_by_id_for_business(
        self,
        *,
        business_id: uuid.UUID,
        item_id: uuid.UUID,
    ) -> CatalogItem | None:
        stmt = select(CatalogItem).where(
            CatalogItem.business_id == business_id,
            CatalogItem.id == item_id,
        )
        return self.db.execute(stmt).scalar_one_or_none()

    def get_by_sku_for_business(
        self,
        *,
        business_id: uuid.UUID,
        sku: str,
        exclude_item_id: uuid.UUID | None = None,
    ) -> CatalogItem | None:
        stmt = select(CatalogItem).where(
            CatalogItem.business_id == business_id,
            CatalogItem.sku == sku.upper(),
        )
        if exclude_item_id is not None:
            stmt = stmt.where(CatalogItem.id != exclude_item_id)
        return self.db.execute(stmt).scalar_one_or_none()

    def create(
        self,
        *,
        business_id: uuid.UUID,
        payload: CatalogItemWriteRequest,
    ) -> CatalogItem:
        item = CatalogItem(
            business_id=business_id,
            item_type=payload.item_type,
            name=payload.name,
            description=payload.description,
            sku=payload.sku,
            category=payload.category,
            unit=payload.unit,
            selling_price=payload.selling_price,
            hsn_code=payload.hsn_code,
            sac_code=payload.sac_code,
            is_active=True,
        )
        self.db.add(item)
        self.db.flush()
        return item

    def update(
        self,
        *,
        item: CatalogItem,
        payload: CatalogItemWriteRequest,
    ) -> CatalogItem:
        item.item_type = payload.item_type
        item.name = payload.name
        item.description = payload.description
        item.sku = payload.sku
        item.category = payload.category
        item.unit = payload.unit
        item.selling_price = payload.selling_price
        item.hsn_code = payload.hsn_code
        item.sac_code = payload.sac_code
        self.db.flush()
        return item

    def set_status(self, *, item: CatalogItem, is_active: bool) -> CatalogItem:
        item.is_active = is_active
        self.db.flush()
        return item
