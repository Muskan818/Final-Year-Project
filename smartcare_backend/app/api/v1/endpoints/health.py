"""Health check, used to confirm the API and database are working."""

from typing import Annotated

from fastapi import APIRouter, Depends
from sqlalchemy import text
from sqlalchemy.ext.asyncio import AsyncSession

from app.db.session import get_db

router = APIRouter(tags=["health"])


@router.get("/health")
async def health(db: Annotated[AsyncSession, Depends(get_db)]) -> dict[str, str]:
    """Run a tiny query. If this succeeds, FastAPI can reach PostgreSQL."""
    await db.execute(text("SELECT 1"))
    return {"status": "ok", "database": "connected"}
