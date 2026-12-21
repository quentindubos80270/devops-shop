import secrets

from flask import Flask
from flask.testing import FlaskClient
from flask_wtf.csrf import generate_csrf


def test_csrf_protection(app: Flask, client: FlaskClient) -> None:
    """Verify that POST requests require a valid CSRF token."""

    app.config["SECRET_KEY"] = secrets.token_hex(32)

    @app.get("/csrf-test/token")
    def get_token() -> str:
        return generate_csrf()

    @app.post("/csrf-test")
    def protected_route() -> str:
        return "OK"

    # Generate a valid CSRF token
    response = client.get("/csrf-test/token")
    assert response.status_code == 200
    token = response.get_data(as_text=True)

    # Reject requests without a token
    response = client.post("/csrf-test")
    assert response.status_code == 400

    # Reject requests with an invalid token
    response = client.post(
        "/csrf-test",
        data={"csrf_token": "invalid"},
    )
    assert response.status_code == 400

    # Accept requests with a valid token
    response = client.post(
        "/csrf-test",
        data={"csrf_token": token},
    )
    assert response.status_code == 200