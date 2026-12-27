"""The rules of registration, login, token refresh and logout."""

from datetime import UTC, datetime, timedelta

import jwt
from fastapi import HTTPException, status
from sqlalchemy import select, update
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.core import security
from app.core.config import get_settings
from app.models import RefreshToken, Role, User, UserProfile
from app.schemas.auth import LoginRequest, RegisterRequest, TokenResponse, UserOut


def to_user_out(user: User) -> UserOut:
    """Convert a database user into its public form."""
    return UserOut(
        id=user.id,
        full_name=user.full_name,
        email=user.email,
        role=user.primary_role,
    )


async def _get_role(db: AsyncSession, name: str) -> Role:
    """Return the role row, creating it the first time it is needed."""
    await db.execute(insert(Role).values(name=name).on_conflict_do_nothing())
    return (await db.execute(select(Role).where(Role.name == name))).scalar_one()


async def _issue_tokens(db: AsyncSession, user: User) -> TokenResponse:
    """Create an access and refresh token pair and save the refresh token hash."""
    settings = get_settings()
    access = security.create_token(
        user.id, "access", timedelta(minutes=settings.access_token_expire_minutes)
    )
    lifetime = timedelta(days=settings.refresh_token_expire_days)
    refresh = security.create_token(user.id, "refresh", lifetime)
    db.add(
        RefreshToken(
            user_id=user.id,
            token_hash=security.token_digest(refresh),
            expires_at=datetime.now(UTC) + lifetime,
        )
    )
    await db.commit()
    return TokenResponse(
        access_token=access, refresh_token=refresh, user=to_user_out(user)
    )


async def register(db: AsyncSession, data: RegisterRequest) -> TokenResponse:
    """Create an account and sign it in. A duplicate email gives 409."""
    user = User(
        email=data.email.lower(),
        full_name=data.full_name,
        password_hash=security.hash_password(data.password),
        roles=[await _get_role(db, data.role)],
        profile=UserProfile(),
    )
    db.add(user)
    try:
        await db.flush()
    except IntegrityError as error:
        await db.rollback()
        raise HTTPException(
            status.HTTP_409_CONFLICT, "An account with this email already exists."
        ) from error
    return await _issue_tokens(db, user)


async def login(db: AsyncSession, data: LoginRequest) -> TokenResponse:
    """Sign in. Wrong email and wrong password give the same message."""
    query = select(User).where(User.email == data.email.lower())
    user = (await db.execute(query)).scalar_one_or_none()
    stored = user.password_hash if user else security.DUMMY_HASH
    valid = security.verify_password(data.password, stored)
    if user is None or not valid or not user.is_active:
        raise HTTPException(
            status.HTTP_401_UNAUTHORIZED, "Incorrect email or password."
        )
    return await _issue_tokens(db, user)


async def refresh(db: AsyncSession, token: str) -> TokenResponse:
    """Swap a refresh token for a new pair (rotation).

    If an already used token is sent again it may have been stolen, so every
    session of that user is ended.
    """
    expired = HTTPException(
        status.HTTP_401_UNAUTHORIZED, "Session expired. Please sign in again."
    )
    try:
        user_id = security.decode_token(token, "refresh")
    except (jwt.InvalidTokenError, ValueError) as error:
        raise expired from error

    query = (
        select(RefreshToken)
        .where(RefreshToken.token_hash == security.token_digest(token))
        .with_for_update()
    )
    record = (await db.execute(query)).scalar_one_or_none()
    if record is None:
        raise expired
    if record.revoked_at is not None:
        await db.execute(
            update(RefreshToken)
            .where(RefreshToken.user_id == user_id, RefreshToken.revoked_at.is_(None))
            .values(revoked_at=datetime.now(UTC))
        )
        await db.commit()
        raise expired

    user = await db.get(User, user_id)
    if user is None or not user.is_active:
        raise expired
    record.revoked_at = datetime.now(UTC)
    return await _issue_tokens(db, user)


async def logout(db: AsyncSession, token: str) -> None:
    """Revoke a refresh token. Unknown tokens are ignored."""
    await db.execute(
        update(RefreshToken)
        .where(
            RefreshToken.token_hash == security.token_digest(token),
            RefreshToken.revoked_at.is_(None),
        )
        .values(revoked_at=datetime.now(UTC))
    )
    await db.commit()
