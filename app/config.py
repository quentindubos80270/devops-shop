class BaseConfig:
    """Common application configuration."""

    DEBUG = False
    TESTING = False

    SESSION_COOKIE_HTTPONLY = True
    SESSION_COOKIE_SAMESITE = "Lax"
    SESSION_COOKIE_SECURE = False


class DevelopmentConfig(BaseConfig):
    """Local development configuration."""

    DEBUG = False


class TestingConfig(BaseConfig):
    """Automated testing configuration."""

    TESTING = True


class ProductionConfig(BaseConfig):
    """Production deployment configuration."""

    SESSION_COOKIE_SECURE = True


CONFIGS = {
    "development": DevelopmentConfig,
    "testing": TestingConfig,
    "production": ProductionConfig,
}