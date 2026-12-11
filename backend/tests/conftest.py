from collections.abc import Generator
import os

from fastapi.testclient import TestClient
import pytest
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import Settings, get_settings
from app.db.base import Base
from app.db.session import get_db
from app.main import create_app


def _get_test_settings() -> Settings:
    return Settings(
        app_env="test",
        debug=False,
        database_url=os.getenv(
            "TEST_DATABASE_URL",
            "postgresql+psycopg://smartbill_user:change_me_local_dev_password@localhost:5432/smartbill_test",
        ),
        test_database_url=os.getenv(
            "TEST_DATABASE_URL",
            "postgresql+psycopg://smartbill_user:change_me_local_dev_password@localhost:5432/smartbill_test",
        ),
        jwt_secret_key="test_only_jwt_secret_key_that_is_over_32_characters_long",
        allow_self_registration=True,
        max_owner_accounts=1,
    )


def _ensure_test_database_exists(test_db_url: str) -> None:
    parsed = make_url(test_db_url)
    target_db = parsed.database
    if not target_db:
        return
    admin_url = parsed.set(database="postgres")
    admin_engine = create_engine(admin_url, isolation_level="AUTOCOMMIT")
    try:
        with admin_engine.connect() as conn:
            exists = conn.execute(
                text("SELECT 1 FROM pg_database WHERE datname = :name"),
                {"name": target_db},
            ).scalar()
            if not exists:
                conn.execute(text(f'CREATE DATABASE "{target_db}"'))
    finally:
        admin_engine.dispose()


@pytest.fixture(scope="session")
def test_settings() -> Settings:
    settings = _get_test_settings()
    _ensure_test_database_exists(settings.test_database_url)
    return settings


@pytest.fixture(scope="session")
def test_engine(test_settings: Settings):
    engine = create_engine(test_settings.test_database_url, pool_pre_ping=True)
    Base.metadata.drop_all(bind=engine)
    Base.metadata.create_all(bind=engine)
    yield engine
    Base.metadata.drop_all(bind=engine)
    engine.dispose()


@pytest.fixture(autouse=True)
def clean_tables(test_engine) -> Generator[None, None, None]:
    yield
    with test_engine.begin() as conn:
        for table in reversed(Base.metadata.sorted_tables):
            conn.execute(table.delete())


@pytest.fixture()
def db_session(test_engine) -> Generator[Session, None, None]:
    testing_session_local = sessionmaker(
        bind=test_engine,
        autocommit=False,
        autoflush=False,
        expire_on_commit=False,
    )
    session = testing_session_local()
    try:
        yield session
    finally:
        session.close()


@pytest.fixture()
def client(db_session: Session, test_settings: Settings) -> Generator[TestClient, None, None]:
    get_settings.cache_clear()
    app = create_app()

    def _override_get_db() -> Generator[Session, None, None]:
        yield db_session

    def _override_get_settings() -> Settings:
        return test_settings

    app.dependency_overrides[get_db] = _override_get_db
    app.dependency_overrides[get_settings] = _override_get_settings

    with TestClient(app) as test_client:
        yield test_client

    app.dependency_overrides.clear()
    get_settings.cache_clear()
