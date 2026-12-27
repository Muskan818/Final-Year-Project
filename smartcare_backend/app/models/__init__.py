"""Import every model here so SQLAlchemy and Alembic can see all tables."""

from app.models.document import (
    MedicalDocument,
    document_appointment_links,
    document_condition_links,
)
from app.models.family import FamilyConnection, FamilyPermission, Notification
from app.models.health import (
    Appointment,
    HealthMetric,
    MedicalCondition,
    MedicationEvent,
    MedicationSchedule,
    Medicine,
    Prescription,
)
from app.models.user import RefreshToken, Role, User, UserProfile, user_roles

__all__ = [
    "Appointment",
    "FamilyConnection",
    "FamilyPermission",
    "HealthMetric",
    "MedicalCondition",
    "MedicalDocument",
    "MedicationEvent",
    "MedicationSchedule",
    "Medicine",
    "Notification",
    "Prescription",
    "RefreshToken",
    "Role",
    "User",
    "UserProfile",
    "document_appointment_links",
    "document_condition_links",
    "user_roles",
]
