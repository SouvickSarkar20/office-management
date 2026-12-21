from fastapi import APIRouter

router = APIRouter()


@router.get("/ping")
def ping_tasks() -> dict[str, str]:
    """Placeholder endpoint verifying the tasks module router is mounted."""
    return {"module": "tasks", "status": "skeleton"}
