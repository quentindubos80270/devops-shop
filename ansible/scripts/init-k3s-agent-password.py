import secrets

import boto3

ssm = boto3.client("ssm", region_name="eu-west-3")

try:
    ssm.put_parameter(
        Name="/devops-shop/shared/k3s/agent-password",
        Value=secrets.token_hex(32),
        Type="SecureString",
        Tier="Standard",
        Overwrite=False,
    )
except ssm.exceptions.ParameterAlreadyExists:
    print("K3s agent password already initialized.")
else:
    print("K3s agent password created successfully.")