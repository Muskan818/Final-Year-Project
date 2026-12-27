"""Reading and updating a patient's own data.

Every query filters by the signed-in user's id, so one patient can never see
another patient's records.
"""

from datetime import UTC, datetime

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.models import Appointment, MedicalCondition, Medicine, User, UserProfile
from app.schemas.patient import (
    AppointmentSummary,
    DashboardOut,
    ProfileOut,
    ProfileUpdate,
)

PROFILE_FIELDS = tuple(f for f in ProfileUpdate.model_fields if f != "full_name")


async def _get_profile(db: AsyncSession, user: User) -> UserProfile:
    """Return the user's profile row, creating it if it is missing."""
    query = select(UserProfile).where(UserProfile.user_id == user.id)
    profile = (await db.execute(query)).scalar_one_or_none()
    if profile is None:
        profile = UserProfile(user_id=user.id)
        db.add(profile)
        await db.commit()
    return profile


def _to_profile_out(user: User, profile: UserProfile) -> ProfileOut:
    """Join the account and profile rows into one response."""
    values = {name: getattr(profile, name) for name in PROFILE_FIELDS}
    return ProfileOut(full_name=user.full_name, email=user.email, **values)


async def read_profile(db: AsyncSession, user: User) -> ProfileOut:
    """Return the signed-in patient's profile."""
    return _to_profile_out(user, await _get_profile(db, user))


async def update_profile(
    db: AsyncSession, user: User, data: ProfileUpdate
) -> ProfileOut:
    """Replace the editable profile fields."""
    profile = await _get_profile(db, user)
    user.full_name = data.full_name
    for name in PROFILE_FIELDS:
        setattr(profile, name, getattr(data, name))
    await db.commit()
    return _to_profile_out(user, profile)


async def read_dashboard(db: AsyncSession, user: User) -> DashboardOut:
    """Collect the dashboard numbers for the signed-in patient."""
    medicines = await db.scalar(
        select(func.count())
        .select_from(Medicine)
        .where(Medicine.user_id == user.id, Medicine.is_active)
    )
    conditions = await db.scalar(
        select(func.count())
        .select_from(MedicalCondition)
        .where(
            MedicalCondition.user_id == user.id, MedicalCondition.status == "active"
        )
    )
    upcoming = (
        Appointment.user_id == user.id,
        Appointment.status == "scheduled",
        Appointment.scheduled_at >= datetime.now(UTC),
    )
    count = await db.scalar(
        select(func.count()).select_from(Appointment).where(*upcoming)
    )
    rows = await db.scalars(
        select(Appointment)
        .where(*upcoming)
        .order_by(Appointment.scheduled_at)
        .limit(3)
    )
    profile = await _get_profile(db, user)
    return DashboardOut(
        active_medicines=medicines or 0,
        active_conditions=conditions or 0,
        upcoming_appointment_count=count or 0,
        upcoming_appointments=[AppointmentSummary.model_validate(a) for a in rows],
        profile_complete=all(
            (profile.date_of_birth, profile.blood_group, profile.phone)
        ),
    )
