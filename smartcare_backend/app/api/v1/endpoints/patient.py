"""Patient-only endpoints."""

from typing import Annotated

from fastapi import APIRouter, Depends

from app.core.dependencies import DbSession, require_role
from app.models import User
from app.schemas.patient import DashboardOut, ProfileOut, ProfileUpdate
from app.services import patient_service

router = APIRouter(prefix="/patient", tags=["patient"])
Patient = Annotated[User, Depends(require_role("patient"))]


@router.get("/profile", response_model=ProfileOut)
async def read_profile(user: Patient, db: DbSession) -> ProfileOut:
    """Get my profile."""
    return await patient_service.read_profile(db, user)


@router.put("/profile", response_model=ProfileOut)
async def update_profile(
    data: ProfileUpdate, user: Patient, db: DbSession
) -> ProfileOut:
    """Save my profile."""
    return await patient_service.update_profile(db, user, data)


@router.get("/dashboard", response_model=DashboardOut)
async def read_dashboard(user: Patient, db: DbSession) -> DashboardOut:
    """Get my dashboard."""
    return await patient_service.read_dashboard(db, user)
