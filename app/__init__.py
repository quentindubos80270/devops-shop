import os
from pathlib import Path

from dotenv import dotenv_values
from flask import Flask

from .config import CONFIGS
from .extensions import csrf,db, migrate


def create_app(config_name: str | None = None) -> Flask:
    """Create and initialize the Flask application."""

    app = Flask(__name__)

    # Select the application configuration
    environment = (
        config_name
        if config_name is not None
        else os.getenv("APP_ENV", "production")
    )

    if environment not in CONFIGS:
        raise ValueError(f"Unknown application environment: {environment}")

    app.config.from_object(CONFIGS[environment])
    app.config["APP_ENV"] = environment

    # Load local environment values in development only
    local_values: dict[str, str | None] = {}

    if environment == "development":
        env_file = Path(__file__).resolve().parents[1] / ".env"
        local_values = dotenv_values(env_file, interpolate=False)

    # Load the secret key
    app.config["SECRET_KEY"] = os.getenv(
        "SECRET_KEY",
        local_values.get("SECRET_KEY"),
    )

    # Validate required security settings
    if environment != "testing" and not app.config["SECRET_KEY"]:
        raise RuntimeError("SECRET_KEY must be configured.")

    # Initialize CSRF protection
    csrf.init_app(app)
    
    # Configure the database
    app.config["SQLALCHEMY_DATABASE_URI"] = os.getenv(
        "DATABASE_URL",
        local_values.get("DATABASE_URL"),
    ) or None

    app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False

    # Initialize database extensions when configured
    if app.config["SQLALCHEMY_DATABASE_URI"]:
        db.init_app(app)
        migrate.init_app(app, db)
        
    # Register blueprints
    from .routes.main import main_bp

    app.register_blueprint(main_bp)

    return app