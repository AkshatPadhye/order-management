import os
os.environ["DATABASE_URL"] = "sqlite:///./test.db"

from fastapi.testclient import TestClient
from app.main import app

def test_health():
    with TestClient(app) as client:
        response = client.get("/health")
        assert response.status_code == 200
        assert response.json() == {"status": "ok"}

def test_create_and_list_order():
    with TestClient(app) as client:
        response = client.post("/orders", json={
            "customer_name": "Test Customer", "total_amount": "25.50"
        })
        assert response.status_code == 201
        assert response.json()["customer_name"] == "Test Customer"
        listed = client.get("/orders")
        assert listed.status_code == 200
        assert any(x["customer_name"] == "Test Customer" for x in listed.json())
