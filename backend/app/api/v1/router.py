from fastapi import APIRouter

from app.api.v1 import auth, business, catalog, customers, health

api_v1_router = APIRouter(prefix="/api/v1")
api_v1_router.include_router(health.router)
api_v1_router.include_router(auth.router)
api_v1_router.include_router(business.router)
api_v1_router.include_router(customers.router)
api_v1_router.include_router(catalog.router)
