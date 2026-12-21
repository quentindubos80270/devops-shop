import pytest

from app.config import CONFIGS


@pytest.mark.parametrize(
    "environment, debug, testing, secure",
    [
        ("development", True, False, False),
        ("testing", False, True, False),
        ("production", False, False, True),
    ],
)
def test_environment_configuration(
    environment: str,
    debug: bool,
    testing: bool,
    secure: bool,
) -> None:
    """Verify environment-specific configuration settings."""

    config = CONFIGS[environment]

    assert config.DEBUG is debug
    assert config.TESTING is testing
    assert config.SESSION_COOKIE_SECURE is secure
    assert config.SESSION_COOKIE_HTTPONLY is True
    assert config.SESSION_COOKIE_SAMESITE == "Lax"