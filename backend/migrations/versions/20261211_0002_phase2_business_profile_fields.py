"""Phase 2: expand businesses table with address, GST, bank, UPI, and invoice info fields

Revision ID: 20261211_0002
Revises: 20261211_0001
Create Date: 2026-12-11 14:15:00+00:00

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa

revision: str = "20261211_0002"
down_revision: Union[str, None] = "20261211_0001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.add_column("businesses", sa.Column("legal_name", sa.String(length=200), nullable=True))
    op.add_column("businesses", sa.Column("alternate_phone", sa.String(length=30), nullable=True))
    op.add_column("businesses", sa.Column("description", sa.Text(), nullable=True))
    op.add_column("businesses", sa.Column("logo_path", sa.String(length=500), nullable=True))

    op.add_column("businesses", sa.Column("address_line_1", sa.String(length=255), nullable=True))
    op.add_column("businesses", sa.Column("address_line_2", sa.String(length=255), nullable=True))
    op.add_column("businesses", sa.Column("city", sa.String(length=100), nullable=True))
    op.add_column("businesses", sa.Column("state", sa.String(length=100), nullable=True))
    op.add_column("businesses", sa.Column("pin_code", sa.String(length=12), nullable=True))
    op.add_column(
        "businesses",
        sa.Column("country", sa.String(length=100), nullable=False, server_default="India"),
    )

    op.add_column(
        "businesses",
        sa.Column(
            "is_gst_registered",
            sa.Boolean(),
            nullable=False,
            server_default=sa.text("false"),
        ),
    )
    op.add_column(
        "businesses",
        sa.Column("gst_registration_type", sa.String(length=80), nullable=True),
    )

    op.add_column("businesses", sa.Column("bank_name", sa.String(length=150), nullable=True))
    op.add_column(
        "businesses",
        sa.Column("bank_account_holder", sa.String(length=150), nullable=True),
    )
    op.add_column(
        "businesses",
        sa.Column("bank_account_number", sa.String(length=50), nullable=True),
    )
    op.add_column("businesses", sa.Column("bank_ifsc_code", sa.String(length=11), nullable=True))
    op.add_column(
        "businesses",
        sa.Column("bank_branch_name", sa.String(length=150), nullable=True),
    )

    op.add_column("businesses", sa.Column("upi_id", sa.String(length=100), nullable=True))
    op.add_column("businesses", sa.Column("upi_display_name", sa.String(length=120), nullable=True))

    op.add_column("businesses", sa.Column("invoice_footer_text", sa.Text(), nullable=True))
    op.add_column("businesses", sa.Column("signature_path", sa.String(length=500), nullable=True))
    op.add_column("businesses", sa.Column("additional_notes", sa.Text(), nullable=True))

    # Backfill structured defaults for any pre-existing Phase 1 rows
    op.execute(
        """
        UPDATE businesses
        SET address_line_1 = COALESCE(address_line_1, LEFT(address, 255)),
            is_gst_registered = CASE WHEN gstin IS NOT NULL AND gstin <> '' THEN true ELSE false END
        """
    )


def downgrade() -> None:
    op.drop_column("businesses", "additional_notes")
    op.drop_column("businesses", "signature_path")
    op.drop_column("businesses", "invoice_footer_text")
    op.drop_column("businesses", "upi_display_name")
    op.drop_column("businesses", "upi_id")
    op.drop_column("businesses", "bank_branch_name")
    op.drop_column("businesses", "bank_ifsc_code")
    op.drop_column("businesses", "bank_account_number")
    op.drop_column("businesses", "bank_account_holder")
    op.drop_column("businesses", "bank_name")
    op.drop_column("businesses", "gst_registration_type")
    op.drop_column("businesses", "is_gst_registered")
    op.drop_column("businesses", "country")
    op.drop_column("businesses", "pin_code")
    op.drop_column("businesses", "state")
    op.drop_column("businesses", "city")
    op.drop_column("businesses", "address_line_2")
    op.drop_column("businesses", "address_line_1")
    op.drop_column("businesses", "logo_path")
    op.drop_column("businesses", "description")
    op.drop_column("businesses", "alternate_phone")
    op.drop_column("businesses", "legal_name")
