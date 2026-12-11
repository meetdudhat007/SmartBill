import math
import uuid

from sqlalchemy.orm import Session

from app.core.errors import ConflictException, NotFoundException
from app.models.business import Business
from app.repositories.catalog_repository import CatalogRepository
from app.schemas.catalog import (
    CatalogItemResponse,
    CatalogItemStatusRequest,
    CatalogItemWriteRequest,
    CatalogListResponse,
)


class CatalogService:
    """Business-scoped product & service catalog management service."""

    def __init__(self, db: Session) -> None:
        self.db = db
        self.catalog = CatalogRepository(db)

    def list_items(
        self,
        *,
        business: Business,
        search: str | None = None,
        item_type: str | None = None,
        category: str | None = None,
        is_active: bool | None = None,
        sort_by: str = "name",
        sort_order: str = "asc",
        page: int = 1,
        page_size: int = 25,
    ) -> CatalogListResponse:
        items, total = self.catalog.list_for_business(
            business_id=business.id,
            search=search,
            item_type=item_type,
            category=category,
            is_active=is_active,
            sort_by=sort_by,
            sort_order=sort_order,
            page=page,
            page_size=page_size,
        )
        categories = self.catalog.list_categories(business_id=business.id)
        total_pages = max(1, math.ceil(total / page_size)) if total > 0 else 1
        return CatalogListResponse(
            items=[CatalogItemResponse.model_validate(item) for item in items],
            categories=categories,
            total=total,
            page=page,
            page_size=page_size,
            total_pages=total_pages,
        )

    def get_item(
        self,
        *,
        business: Business,
        item_id: uuid.UUID,
    ) -> CatalogItemResponse:
        item = self.catalog.get_by_id_for_business(
            business_id=business.id,
            item_id=item_id,
        )
        if item is None:
            raise NotFoundException(
                message="Catalog item was not found for this business.",
                code="CATALOG_ITEM_NOT_FOUND",
            )
        return CatalogItemResponse.model_validate(item)

    def create_item(
        self,
        *,
        business: Business,
        payload: CatalogItemWriteRequest,
    ) -> CatalogItemResponse:
        if payload.sku:
            duplicate = self.catalog.get_by_sku_for_business(
                business_id=business.id,
                sku=payload.sku,
            )
            if duplicate is not None:
                raise ConflictException(
                    message=f"SKU '{payload.sku}' is already assigned to '{duplicate.name}'.",
                    code="DUPLICATE_CATALOG_SKU",
                )

        item = self.catalog.create(business_id=business.id, payload=payload)
        self.db.commit()
        self.db.refresh(item)
        return CatalogItemResponse.model_validate(item)

    def update_item(
        self,
        *,
        business: Business,
        item_id: uuid.UUID,
        payload: CatalogItemWriteRequest,
    ) -> CatalogItemResponse:
        item = self.catalog.get_by_id_for_business(
            business_id=business.id,
            item_id=item_id,
        )
        if item is None:
            raise NotFoundException(
                message="Catalog item was not found for this business.",
                code="CATALOG_ITEM_NOT_FOUND",
            )

        if payload.sku:
            duplicate = self.catalog.get_by_sku_for_business(
                business_id=business.id,
                sku=payload.sku,
                exclude_item_id=item.id,
            )
            if duplicate is not None:
                raise ConflictException(
                    message=f"SKU '{payload.sku}' is already assigned to '{duplicate.name}'.",
                    code="DUPLICATE_CATALOG_SKU",
                )

        updated = self.catalog.update(item=item, payload=payload)
        self.db.commit()
        self.db.refresh(updated)
        return CatalogItemResponse.model_validate(updated)

    def update_item_status(
        self,
        *,
        business: Business,
        item_id: uuid.UUID,
        payload: CatalogItemStatusRequest,
    ) -> CatalogItemResponse:
        item = self.catalog.get_by_id_for_business(
            business_id=business.id,
            item_id=item_id,
        )
        if item is None:
            raise NotFoundException(
                message="Catalog item was not found for this business.",
                code="CATALOG_ITEM_NOT_FOUND",
            )

        updated = self.catalog.set_status(item=item, is_active=payload.is_active)
        self.db.commit()
        self.db.refresh(updated)
        return CatalogItemResponse.model_validate(updated)
