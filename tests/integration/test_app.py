import secrets
from unittest.mock import Mock

import pytest
from flask import Flask
from flask.testing import FlaskClient
from sqlalchemy import text

from app import create_app
from app.extensions import db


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

def test_development_local_configuration(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    """Verify local configuration loading in development."""

    local_secret = secrets.token_hex(32)

    loader = Mock(return_value={"SECRET_KEY": local_secret})
    monkeypatch.setattr("app.dotenv_values", loader)

    app = create_app("development")

    assert app.debug is True
    assert app.config["SECRET_KEY"] == local_secret
    loader.assert_called_once()

def test_database_extensions(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    """Verify database extension initialization and connectivity."""

    monkeypatch.setenv("DATABASE_URL", "sqlite:///:memory:")

    app = create_app("testing")

    assert "sqlalchemy" in app.extensions
    assert "migrate" in app.extensions

    with app.app_context():
        try:
            result = db.session.execute(text("SELECT 1"))
            assert result.scalar_one() == 1
        finally:
            db.session.remove()
            db.engine.dispose()

def test_health_endpoint(client: FlaskClient) -> None:
    """Verify that the health endpoint reports application availability."""

    response = client.get("/health")

    assert response.status_code == 200
    assert response.get_json() == {"status": "ok"}