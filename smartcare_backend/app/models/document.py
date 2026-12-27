"""Medical documents and their links to conditions and appointments."""

import uuid

from sqlalchemy import Column, ForeignKey, String, Table
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base, TimestampMixin, UUIDMixin, user_fk
from app.models.health import Appointment, MedicalCondition

document_condition_links = Table(
    "document_condition_links",
    Base.metadata,
    Column(
        "document_id",
        ForeignKey("medical_documents.id", ondelete="CASCADE"),
        primary_key=True,
    ),
    Column(
        "condition_id",
        ForeignKey("medical_conditions.id", ondelete="CASCADE"),
        primary_key=True,
    ),
)

document_appointment_links = Table(
    "document_appointment_links",
    Base.metadata,
    Column(
        "document_id",
        ForeignKey("medical_documents.id", ondelete="CASCADE"),
        primary_key=True,
    ),
    Column(
        "appointment_id",
        ForeignKey("appointments.id", ondelete="CASCADE"),
        primary_key=True,
    ),
)


class MedicalDocument(UUIDMixin, TimestampMixin, Base):
    """Details of an uploaded file. The file itself is kept outside the database."""

    __tablename__ = "medical_documents"

    user_id: Mapped[uuid.UUID] = user_fk()
    title: Mapped[str] = mapped_column(String(150))
    file_path: Mapped[str] = mapped_column(String(400))
    mime_type: Mapped[str] = mapped_column(String(100))

    conditions: Mapped[list[MedicalCondition]] = relationship(
        secondary=document_condition_links
    )
    appointments: Mapped[list[Appointment]] = relationship(
        secondary=document_appointment_links
    )
