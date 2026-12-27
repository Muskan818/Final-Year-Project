"""Test setup: a separate, empty test database for every test."""

import asyncio
from collections.abc import Iterator

import pytest
from fastapi.testclient import TestClient
from sqlalchemy.ext.asyncio import async_sessionmaker, create_async_engine
from sqlalchemy.pool import NullPool

from app import models  # noqa: F401
from app.core.config import get_settings
from app.db.base import Base
from app.db.session import get_db
from app.main import app


@pytest.fixture
def client() -> Iterator[TestClient]:
    """Return an API client connected to freshly created test tables."""
    url = get_settings().test_database_url
    # Tables are deleted below, so refuse anything that is not a test database.
    assert url and url.endswith("_test"), "Set TEST_DATABASE_URL to a *_test database"
    engine = create_async_engine(url, poolclass=NullPool)
    sessions = async_sessionmaker(engine, expire_on_commit=False)

    async def reset() -> None:
        """Drop and recreate all tables."""
        async with engine.begin() as connection:
            await connection.run_sync(Base.metadata.drop_all)
            await connection.run_sync(Base.metadata.create_all)

    async def test_db():
        """Replace the real database session during tests."""
        async with sessions() as session:
            yield session

    asyncio.run(reset())
    app.dependency_overrides[get_db] = test_db
    with TestClient(app) as test_client:
        yield test_client
    app.dependency_overrides.clear()
