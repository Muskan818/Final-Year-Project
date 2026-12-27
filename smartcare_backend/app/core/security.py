"""Password hashing and JWT handling."""

import hashlib
import uuid
from datetime import UTC, datetime, timedelta

import jwt
from pwdlib import PasswordHash

from app.core.config import get_settings

password_hasher = PasswordHash.recommended()  # Argon2

# Used when an email does not exist, so both cases take a similar time.
DUMMY_HASH = password_hasher.hash("not-a-real-password")


def hash_password(password: str) -> str:
    """Return the Argon2 hash of a password."""
    return password_hasher.hash(password)


def verify_password(password: str, password_hash: str) -> bool:
    """Check a password against a stored hash."""
    return password_hasher.verify(password, password_hash)


def create_token(user_id: uuid.UUID, token_type: str, lifetime: timedelta) -> str:
    """Create a signed JWT of type "access" or "refresh"."""
    settings = get_settings()
    now = datetime.now(UTC)
    payload = {
        "sub": str(user_id),
        "type": token_type,
        "iat": now,
        "exp": now + lifetime,
        "jti": str(uuid.uuid4()),
    }
    return jwt.encode(payload, settings.secret_key, algorithm=settings.jwt_algorithm)


def decode_token(token: str, expected_type: str) -> uuid.UUID:
    """Return the user id inside a token.

    Raises jwt.InvalidTokenError if the token is forged, expired or of the
    wrong type.
    """
    settings = get_settings()
    payload = jwt.decode(
        token,
        settings.secret_key,
        algorithms=[settings.jwt_algorithm],
        options={"require": ["sub", "type", "exp"]},
    )
    if payload["type"] != expected_type:
        raise jwt.InvalidTokenError("Wrong token type")
    return uuid.UUID(payload["sub"])


def token_digest(token: str) -> str:
    """Return the SHA-256 of a refresh token. Only this is stored."""
    return hashlib.sha256(token.encode()).hexdigest()
