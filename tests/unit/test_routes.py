from unittest.mock import Mock

import pytest

from app.routes.main import index


def test_index_renders_homepage(
    monkeypatch: pytest.MonkeyPatch,
) -> None:
    """Verify that the homepage route selects the correct template."""

    renderer = Mock(return_value="Homepage content")

    monkeypatch.setattr(
        "app.routes.main.render_template",
        renderer,
    )

    result = index()

    assert result == "Homepage content"
    renderer.assert_called_once_with("index.html")