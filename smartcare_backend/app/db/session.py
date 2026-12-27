"""The connection between FastAPI and PostgreSQL."""

from collections.abc import AsyncIterator

from sqlalchemy.ext.asyncio import AsyncSession, async_sessionmaker, create_async_engine

from app.core.config import get_settings

# pool_pre_ping replaces dead connections, e.g. after PostgreSQL restarts.
engine = create_async_engine(get_settings().database_url, pool_pre_ping=True)

SessionLocal = async_sessionmaker(engine, expire_on_commit=False)


async def get_db() -> AsyncIterator[AsyncSession]:
    """Give one database session to one request and close it afterwards."""
    async with SessionLocal() as session:
        yield session
