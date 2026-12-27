"""Endpoints about the signed-in user."""

from fastapi import APIRouter

from app.core.dependencies import CurrentUser
from app.schemas.auth import UserOut
from app.services.auth_service import to_user_out

router = APIRouter(prefix="/users", tags=["users"])


@router.get("/me", response_model=UserOut)
async def read_me(user: CurrentUser) -> UserOut:
    """Return the signed-in user's account."""
    return to_user_out(user)
