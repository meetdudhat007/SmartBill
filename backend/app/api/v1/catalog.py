from typing import Literal
import uuid

from fastapi import APIRouter, Depends, Query, status
from sqlalchemy.orm import Session

from app.api.deps import get_owner_business
from app.db.session import get_db
from app.models.business import Business
from app.schemas.catalog import (
    CatalogItemResponse,
    CatalogItemStatusRequest,
    CatalogItemTypeLiteral,
    CatalogItemWriteRequest,
    CatalogListResponse,
)
from app.services.catalog_service import CatalogService

router = APIRouter(prefix="/catalog", tags=["Product & Service Catalog"])


@router.get(
    "",
    response_model=CatalogListResponse,
    summary="List catalog items for the owner's business",
    description="Supports search by name/SKU, filtering by type/category/active status, sorting, and pagination.",
)
def list_catalog_items(
    search: str | None = Query(default=None, max_length=120),
    item_type: CatalogItemTypeLiteral | None = Query(default=None),
    category: str | None = Query(default=None, max_length=100),
    is_active: bool | None = Query(default=None),
    sort_by: Literal["name", "price", "updated_at"] = Query(default="name"),
    sort_order: Literal["asc", "desc"] = Query(default="asc"),
    page: int = Query(default=1, ge=1),
    page_size: int = Query(default=25, ge=1, le=100),
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CatalogListResponse:
    return CatalogService(db).list_items(
        business=business,
        search=search,
        item_type=item_type,
        category=category,
        is_active=is_active,
        sort_by=sort_by,
        sort_order=sort_order,
        page=page,
        page_size=page_size,
    )


@router.post(
    "",
    response_model=CatalogItemResponse,
    status_code=status.HTTP_201_CREATED,
    summary="Create a product or service catalog item",
)
def create_catalog_item(
    payload: CatalogItemWriteRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CatalogItemResponse:
    return CatalogService(db).create_item(business=business, payload=payload)


@router.get(
    "/{item_id}",
    response_model=CatalogItemResponse,
    summary="Get catalog item details",
)
def get_catalog_item(
    item_id: uuid.UUID,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CatalogItemResponse:
    return CatalogService(db).get_item(business=business, item_id=item_id)


@router.put(
    "/{item_id}",
    response_model=CatalogItemResponse,
    summary="Update a catalog item",
    description="Updates product or service details while preserving the item UUID.",
)
def update_catalog_item(
    item_id: uuid.UUID,
    payload: CatalogItemWriteRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CatalogItemResponse:
    return CatalogService(db).update_item(
        business=business,
        item_id=item_id,
        payload=payload,
    )


@router.patch(
    "/{item_id}/status",
    response_model=CatalogItemResponse,
    summary="Activate or deactivate a catalog item",
)
def update_catalog_item_status(
    item_id: uuid.UUID,
    payload: CatalogItemStatusRequest,
    business: Business = Depends(get_owner_business),
    db: Session = Depends(get_db),
) -> CatalogItemResponse:
    return CatalogService(db).update_item_status(
        business=business,
        item_id=item_id,
        payload=payload,
    )
