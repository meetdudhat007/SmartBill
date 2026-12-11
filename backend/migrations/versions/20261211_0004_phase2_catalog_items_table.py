"""Phase 2: create catalog_items table

Revision ID: 20261211_0004
Revises: 20261211_0003
Create Date: 2026-12-11 14:45:00+00:00

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa
from sqlalchemy.dialects import postgresql

revision: str = "20261211_0004"
down_revision: Union[str, None] = "20261211_0003"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.create_table(
        "catalog_items",
        sa.Column("id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("business_id", postgresql.UUID(as_uuid=True), nullable=False),
        sa.Column("item_type", sa.String(length=20), nullable=False),
        sa.Column("name", sa.String(length=200), nullable=False),
        sa.Column("description", sa.Text(), nullable=True),
        sa.Column("sku", sa.String(length=64), nullable=True),
        sa.Column("category", sa.String(length=100), nullable=True),
        sa.Column("unit", sa.String(length=40), nullable=False),
        sa.Column("selling_price", sa.Numeric(precision=12, scale=2), nullable=False),
        sa.Column("hsn_code", sa.String(length=16), nullable=True),
        sa.Column("sac_code", sa.String(length=16), nullable=True),
        sa.Column("is_active", sa.Boolean(), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.Column("updated_at", sa.DateTime(timezone=True), nullable=False),
        sa.CheckConstraint(
            "item_type IN ('product', 'service')",
            name="ck_catalog_items_item_type",
        ),
        sa.CheckConstraint(
            "selling_price >= 0",
            name="ck_catalog_items_non_negative_price",
        ),
        sa.ForeignKeyConstraint(["business_id"], ["businesses.id"], ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("id"),
    )
    op.create_index("ix_catalog_items_business_id", "catalog_items", ["business_id"], unique=False)
    op.create_index("ix_catalog_items_name", "catalog_items", ["name"], unique=False)
    op.create_index("ix_catalog_items_sku", "catalog_items", ["sku"], unique=False)
    op.create_index("ix_catalog_items_category", "catalog_items", ["category"], unique=False)
    op.create_index("ix_catalog_items_is_active", "catalog_items", ["is_active"], unique=False)
    op.create_index(
        "uq_catalog_items_business_sku",
        "catalog_items",
        ["business_id", "sku"],
        unique=True,
        postgresql_where=sa.text("sku IS NOT NULL"),
    )


def downgrade() -> None:
    op.drop_index("uq_catalog_items_business_sku", table_name="catalog_items")
    op.drop_index("ix_catalog_items_is_active", table_name="catalog_items")
    op.drop_index("ix_catalog_items_category", table_name="catalog_items")
    op.drop_index("ix_catalog_items_sku", table_name="catalog_items")
    op.drop_index("ix_catalog_items_name", table_name="catalog_items")
    op.drop_index("ix_catalog_items_business_id", table_name="catalog_items")
    op.drop_table("catalog_items")
