"""Tests of registration, login and tokens."""

from fastapi.testclient import TestClient

USER = {"full_name": "Test User", "email": "test@example.com", "password": "secret123"}


def test_register_then_read_me(client: TestClient) -> None:
    """A new account can use its access token."""
    body = client.post("/api/v1/auth/register", json=USER).json()
    headers = {"Authorization": f"Bearer {body['access_token']}"}
    me = client.get("/api/v1/users/me", headers=headers)
    assert me.status_code == 200
    assert me.json()["role"] == "patient"


def test_duplicate_email_rejected(client: TestClient) -> None:
    """The same email cannot register twice."""
    client.post("/api/v1/auth/register", json=USER)
    assert client.post("/api/v1/auth/register", json=USER).status_code == 409


def test_wrong_password_rejected(client: TestClient) -> None:
    """A wrong password gives 401."""
    client.post("/api/v1/auth/register", json=USER)
    login = {"email": USER["email"], "password": "wrong1234"}
    assert client.post("/api/v1/auth/login", json=login).status_code == 401


def test_admin_cannot_self_register(client: TestClient) -> None:
    """The admin role is refused."""
    response = client.post("/api/v1/auth/register", json={**USER, "role": "admin"})
    assert response.status_code == 422


def test_refresh_token_works_once(client: TestClient) -> None:
    """A used refresh token cannot be used again."""
    token = client.post("/api/v1/auth/register", json=USER).json()["refresh_token"]
    body = {"refresh_token": token}
    assert client.post("/api/v1/auth/refresh", json=body).status_code == 200
    assert client.post("/api/v1/auth/refresh", json=body).status_code == 401
