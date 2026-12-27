"""Collects every version 1 endpoint under one router."""

from fastapi import APIRouter

from app.api.v1.endpoints import auth, health, patient, users

api_router = APIRouter()
api_router.include_router(health.router)
api_router.include_router(auth.router)
api_router.include_router(users.router)
api_router.include_router(patient.router)
