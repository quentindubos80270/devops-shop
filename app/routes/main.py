from flask import Blueprint, render_template

main_bp = Blueprint("main", __name__)


@main_bp.route("/")
def index() -> str:
    """Return the application home page."""

    return render_template("index.html")

@main_bp.get("/health")
def health() -> tuple[dict[str, str], int]:
    """Return the application health status."""
    return {"status": "ok"}, 200