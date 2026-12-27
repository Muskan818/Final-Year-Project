"""Family connections, their permissions, and notifications."""

import uuid

from sqlalchemy import CheckConstraint, ForeignKey, String, Text, UniqueConstraint
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base, TimestampMixin, UUIDMixin, user_fk


class FamilyConnection(UUIDMixin, TimestampMixin, Base):
    """A link between a patient and a caregiver."""

    __tablename__ = "family_connections"
    __table_args__ = (
        UniqueConstraint("patient_id", "caregiver_id"),
        CheckConstraint("patient_id <> caregiver_id", name="not_self"),
    )

    patient_id: Mapped[uuid.UUID] = user_fk()
    caregiver_id: Mapped[uuid.UUID] = user_fk()
    status: Mapped[str] = mapped_column(String(20), default="pending")

    permissions: Mapped[list["FamilyPermission"]] = relationship(
        back_populates="connection", cascade="all, delete-orphan"
    )


class FamilyPermission(UUIDMixin, TimestampMixin, Base):
    """One thing the caregiver is allowed to do, e.g. view_appointments."""

    __tablename__ = "family_permissions"
    __table_args__ = (UniqueConstraint("connection_id", "permission"),)

    connection_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("family_connections.id", ondelete="CASCADE")
    )
    permission: Mapped[str] = mapped_column(String(60))

    connection: Mapped[FamilyConnection] = relationship(back_populates="permissions")


class Notification(UUIDMixin, TimestampMixin, Base):
    """A message shown to one user."""

    __tablename__ = "notifications"

    user_id: Mapped[uuid.UUID] = user_fk()
    title: Mapped[str] = mapped_column(String(150))
    body: Mapped[str] = mapped_column(Text)
    is_read: Mapped[bool] = mapped_column(default=False)
