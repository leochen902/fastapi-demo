from fastapi.testclient import TestClient

from app import app

client = TestClient(app)


def test_read_root():
    """Test if root route works correctly"""
    response = client.get("/")
    assert response.status_code == 200
    assert response.json() == {"message": "Hello from FastAPI in Docker!"}


def test_read_root_response_type():
    """Test the data type of root route response"""
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert isinstance(data, dict)
    assert "message" in data
    assert isinstance(data["message"], str)


def test_read_root_message_content():
    """Test the message content of root route response"""
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert data["message"] == "Hello from FastAPI in Docker!"


def test_nonexistent_endpoint():
    """Test if non-existent endpoint returns 404"""
    response = client.get("/nonexistent")
    assert response.status_code == 404
