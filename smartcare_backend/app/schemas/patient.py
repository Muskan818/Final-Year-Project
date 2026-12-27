"""Shapes of the patient profile and dashboard."""

import uuid
from datetime import date, datetime
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator


class ProfileUpdate(BaseModel):
    """Editable profile fields. Empty text is saved as "not set"."""

    full_name: str = Field(min_length=2, max_length=120)
    date_of_birth: date | None = None
    gender: Literal["female", "male", "other"] | None = None
    blood_group: (
        Literal["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"] | None
    ) = None
    phone: str | None = Field(default=None, max_length=20)
    address: str | None = Field(default=None, max_length=255)
    emergency_contact_name: str | None = Field(default=None, max_length=120)
    emergency_contact_phone: str | None = Field(default=None, max_length=20)
    allergies: str | None = Field(default=None, max_length=2000)

    @field_validator("*", mode="before")
    @classmethod
    def blank_to_none(cls, value: object) -> object:
        """Trim text and turn an empty string into None."""
        if isinstance(value, str):
            return value.strip() or None
        return value

    @field_validator("date_of_birth")
    @classmethod
    def not_in_future(cls, value: date | None) -> date | None:
        """A birth date cannot be after today."""
        if value and value > date.today():
            raise ValueError("Date of birth cannot be in the future")
        return value


class ProfileOut(ProfileUpdate):
    """The profile as returned by the API."""

    email: str


class AppointmentSummary(BaseModel):
    """A short view of an appointment for the dashboard."""

    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    title: str
    doctor_name: str | None
    scheduled_at: datetime


class DashboardOut(BaseModel):
    """Numbers and lists shown on the patient dashboard."""

    active_medicines: int
    active_conditions: int
    upcoming_appointment_count: int
    upcoming_appointments: list[AppointmentSummary]
    profile_complete: bool
