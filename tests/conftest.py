import pytest
from flask import Flask
from flask.testing import FlaskClient

from app import create_app


@pytest.fixture(autouse=True)
def clean_environment(monkeypatch: pytest.MonkeyPatch) -> None:
    """Isolate tests from external environment variables."""

    monkeypatch.delenv("APP_ENV", raising=False)
    monkeypatch.delenv("SECRET_KEY", raising=False)
    monkeypatch.delenv("DATABASE_URL", raising=False)


@pytest.fixture
def app() -> Flask:
    """Create an application instance for testing."""

    return create_app("testing")


@pytest.fixture
def client(app: Flask) -> FlaskClient:
    """Create a test client for HTTP requests."""

    return app.test_client()