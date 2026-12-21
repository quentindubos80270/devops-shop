import secrets

import pytest
from flask import Flask
from flask.testing import FlaskClient

from app import create_app


def test_application_configuration(app: Flask) -> None:
    """Verify the testing configuration."""

    assert app.testing is True
    assert app.debug is False
    assert app.config["APP_ENV"] == "testing"


def test_homepage_status(client: FlaskClient) -> None:
    """Verify that the homepage is accessible."""

    response = client.get("/")

    assert response.status_code == 200


def test_homepage_content(client: FlaskClient) -> None:
    """Verify the homepage content."""

    response = client.get("/")

    assert "Bienvenue sur DevOps Shop" in response.get_data(as_text=True)


def test_unknown_route(client: FlaskClient) -> None:
    """Verify the response for an unknown route."""

    response = client.get("/unknown-route")

    assert response.status_code == 404


def test_production_without_secret() -> None:
    """Verify that production requires a secret key."""

    with pytest.raises(RuntimeError, match="SECRET_KEY must be configured"):
        create_app("production")


def test_production_with_secret(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    """Verify the secure production configuration."""

    monkeypatch.setenv("SECRET_KEY", secrets.token_hex(32))

    app = create_app("production")

    assert app.debug is False
    assert app.testing is False
    assert app.config["SESSION_COOKIE_SECURE"] is True
    assert app.config["SESSION_COOKIE_HTTPONLY"] is True
    assert app.config["SESSION_COOKIE_SAMESITE"] == "Lax"


def test_invalid_environment() -> None:
    """Verify that unknown environments are rejected."""

    with pytest.raises(ValueError, match="Unknown application environment"):
        create_app("invalid")