"""Reusable FastAPI dependencies: the database, current user and role checks."""

from collections.abc import Callable, Coroutine
from typing import Annotated, Any

import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.security import decode_token
from app.db.session import get_db
from app.models import User

bearer = HTTPBearer(auto_error=False)
DbSession = Annotated[AsyncSession, Depends(get_db)]


async def get_current_user(
    db: DbSession,
    credentials: Annotated[HTTPAuthorizationCredentials | None, Depends(bearer)],
) -> User:
    """Return the user who owns the access token, or reply 401."""
    error = HTTPException(
        status.HTTP_401_UNAUTHORIZED,
        "Not signed in.",
        headers={"WWW-Authenticate": "Bearer"},
    )
    if credentials is None:
        raise error
    try:
        user_id = decode_token(credentials.credentials, "access")
    except (jwt.InvalidTokenError, ValueError) as cause:
        raise error from cause
    user = await db.get(User, user_id)
    if user is None or not user.is_active:
        raise error
    return user


CurrentUser = Annotated[User, Depends(get_current_user)]


def require_role(role: str) -> Callable[..., Coroutine[Any, Any, User]]:
    """Build a dependency that allows only users with the given role."""

    async def check(user: CurrentUser) -> User:
        """Reply 403 if the signed-in user lacks the role."""
        if role not in {r.name for r in user.roles}:
            raise HTTPException(status.HTTP_403_FORBIDDEN, "Not allowed.")
        return user

    return check
