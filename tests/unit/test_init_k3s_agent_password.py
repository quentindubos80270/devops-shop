import re
import runpy
import sys
from pathlib import Path
from types import ModuleType
from unittest.mock import ANY, Mock

import pytest

SCRIPT = (
    Path(__file__).resolve().parents[2]
    / "ansible"
    / "scripts"
    / "init-k3s-agent-password.py"
)


class ParameterAlreadyExists(Exception):
    pass


@pytest.fixture
def mock_ssm(monkeypatch):
    ssm = Mock()
    ssm.exceptions.ParameterAlreadyExists = ParameterAlreadyExists

    boto3 = ModuleType("boto3")
    monkeypatch.setattr(
    boto3,
    "client",
    Mock(return_value=ssm),
    raising=False,
)

    monkeypatch.setitem(sys.modules, "boto3", boto3)

    return ssm


@pytest.mark.parametrize(
    ("already_exists", "expected_message"),
    [
        (False, "K3s agent password created successfully."),
        (True, "K3s agent password already initialized."),
    ],
)
def test_initialize_k3s_agent_password(
    mock_ssm,
    capsys,
    already_exists,
    expected_message,
):
    if already_exists:
        mock_ssm.put_parameter.side_effect = ParameterAlreadyExists

    runpy.run_path(str(SCRIPT), run_name="__main__")

    mock_ssm.put_parameter.assert_called_once_with(
        Name="/devops-shop/shared/k3s/agent-password",
        Value=ANY,
        Type="SecureString",
        Tier="Standard",
        Overwrite=False,
    )

    generated_value = mock_ssm.put_parameter.call_args.kwargs["Value"]

    assert re.fullmatch(r"[a-f0-9]{64}", generated_value)

    output = capsys.readouterr().out

    assert expected_message in output
    assert generated_value not in output