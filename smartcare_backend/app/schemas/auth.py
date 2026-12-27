"""Request and response shapes of the authentication endpoints."""

import uuid
from typing import Literal

from pydantic import BaseModel, EmailStr, Field, field_validator


class RegisterRequest(BaseModel):
    """Data needed to create an account. Administrators cannot self-register."""

    full_name: str = Field(min_length=2, max_length=120)
    email: EmailStr
    password: str = Field(min_length=8, max_length=128)
    role: Literal["patient", "caregiver", "healthcare_viewer"] = "patient"

    @field_validator("full_name", mode="before")
    @classmethod
    def strip_name(cls, value: object) -> object:
        """Remove spaces around the name before checking its length."""
        return value.strip() if isinstance(value, str) else value

    @field_validator("password")
    @classmethod
    def check_strength(cls, value: str) -> str:
        """Require a letter and a number, the same rule as the app."""
        if not any(c.isalpha() for c in value) or not any(c.isdigit() for c in value):
            raise ValueError("Include at least one letter and one number")
        return value


class LoginRequest(BaseModel):
    """Email and password."""

    email: EmailStr
    password: str = Field(min_length=1, max_length=128)


class RefreshRequest(BaseModel):
    """A refresh token, used to renew or end a session."""

    refresh_token: str


class UserOut(BaseModel):
    """Public details of a user. Never includes the password hash."""

    id: uuid.UUID
    full_name: str
    email: str
    role: str


class TokenResponse(BaseModel):
    """Tokens plus the signed-in user."""

    access_token: str
    refresh_token: str
    token_type: str = "bearer"
    user: UserOut
