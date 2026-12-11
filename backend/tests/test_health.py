from fastapi.testclient import TestClient


def test_root_health_returns_connected_postgres(client: TestClient) -> None:
    response = client.get("/health")
    assert response.status_code == 200
    body = response.json()
    assert body["status"] == "ok"
    assert body["service"] == "SmartBill"
    assert body["database"] == "connected"
    assert body["environment"] == "test"


def test_v1_health_returns_connected_postgres(client: TestClient) -> None:
    response = client.get("/api/v1/health")
    assert response.status_code == 200
    body = response.json()
    assert body["status"] == "ok"
    assert body["database"] == "connected"
