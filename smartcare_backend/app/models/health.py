"""Conditions, appointments, medicines, prescriptions and health metrics."""

import uuid
from datetime import date, datetime, time
from decimal import Decimal

from sqlalchemy import DateTime, ForeignKey, Numeric, String, Text
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base, TimestampMixin, UUIDMixin, user_fk


class MedicalCondition(UUIDMixin, TimestampMixin, Base):
    """A condition recorded by a patient, e.g. diabetes."""

    __tablename__ = "medical_conditions"

    user_id: Mapped[uuid.UUID] = user_fk()
    name: Mapped[str] = mapped_column(String(120))
    diagnosed_on: Mapped[date | None]
    status: Mapped[str] = mapped_column(String(20), default="active")
    notes: Mapped[str | None] = mapped_column(Text)


class Appointment(UUIDMixin, TimestampMixin, Base):
    """A healthcare appointment."""

    __tablename__ = "appointments"

    user_id: Mapped[uuid.UUID] = user_fk()
    condition_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("medical_conditions.id", ondelete="SET NULL")
    )
    title: Mapped[str] = mapped_column(String(150))
    doctor_name: Mapped[str | None] = mapped_column(String(120))
    location: Mapped[str | None] = mapped_column(String(200))
    scheduled_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), index=True)
    status: Mapped[str] = mapped_column(String(20), default="scheduled")


class Medicine(UUIDMixin, TimestampMixin, Base):
    """A medicine owned by a patient."""

    __tablename__ = "medicines"

    user_id: Mapped[uuid.UUID] = user_fk()
    name: Mapped[str] = mapped_column(String(150))
    dosage: Mapped[str | None] = mapped_column(String(60))
    form: Mapped[str | None] = mapped_column(String(30))
    stock_quantity: Mapped[int | None]
    expiry_date: Mapped[date | None]
    is_active: Mapped[bool] = mapped_column(default=True)

    schedules: Mapped[list["MedicationSchedule"]] = relationship(
        back_populates="medicine", cascade="all, delete-orphan"
    )


class MedicationSchedule(UUIDMixin, TimestampMixin, Base):
    """When a medicine should be taken each day."""

    __tablename__ = "medication_schedules"

    medicine_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("medicines.id", ondelete="CASCADE"), index=True
    )
    time_of_day: Mapped[time]
    start_date: Mapped[date]
    end_date: Mapped[date | None]

    medicine: Mapped[Medicine] = relationship(back_populates="schedules")
    events: Mapped[list["MedicationEvent"]] = relationship(
        back_populates="schedule", cascade="all, delete-orphan"
    )


class MedicationEvent(UUIDMixin, TimestampMixin, Base):
    """What happened to one planned dose: pending, taken, missed or skipped."""

    __tablename__ = "medication_events"

    schedule_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("medication_schedules.id", ondelete="CASCADE"), index=True
    )
    due_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), index=True)
    status: Mapped[str] = mapped_column(String(20), default="pending")

    schedule: Mapped[MedicationSchedule] = relationship(back_populates="events")


class Prescription(UUIDMixin, TimestampMixin, Base):
    """A prescription issued to a patient."""

    __tablename__ = "prescriptions"

    user_id: Mapped[uuid.UUID] = user_fk()
    appointment_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("appointments.id", ondelete="SET NULL")
    )
    doctor_name: Mapped[str | None] = mapped_column(String(120))
    issued_on: Mapped[date]
    notes: Mapped[str | None] = mapped_column(Text)


class HealthMetric(UUIDMixin, TimestampMixin, Base):
    """One measurement, e.g. blood pressure or glucose."""

    __tablename__ = "health_metrics"

    user_id: Mapped[uuid.UUID] = user_fk()
    metric_type: Mapped[str] = mapped_column(String(40))
    value: Mapped[Decimal] = mapped_column(Numeric(12, 2))
    unit: Mapped[str] = mapped_column(String(20))
    measured_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
