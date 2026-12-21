from fastapi.testclient import TestClient


def test_health_check(client: TestClient) -> None:
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"


def test_tasks_ping(client: TestClient) -> None:
    response = client.get("/api/v1/tasks/ping")
    assert response.status_code == 200
    assert response.json() == {"module": "tasks", "status": "skeleton"}
