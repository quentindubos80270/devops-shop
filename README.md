# DevOps Shop

## Project Overview

DevOps Shop is an e-commerce reservation platform designed
for small and medium-sized businesses.

The project is developed as part of the Bachelor
Administrateur Système DevOps at ISCOD.

Its main objective is to demonstrate the implementation
of a secure, automated, reproducible and cloud-native
application infrastructure.

## Functional Scope

The planned application features include:

- Product catalog
- Categories and subcategories
- User account management
- Shopping cart
- Product reservations
- Stock management
- Administration interface

Online payment is outside the project scope.

## Target Technology Stack

| Domain | Technologies |
| --- | --- |
| Application | Python, Flask |
| Database | MySQL, SQLAlchemy, Alembic |
| Testing | Pytest |
| Containerization | Docker, Docker Compose |
| Cloud | Amazon Web Services |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible, Cloud-Init |
| Kubernetes | K3s, Helm |
| GitOps | Flux CD |
| CI/CD | GitHub Actions |
| Code Quality | SonarQube Cloud |
| Security | Trivy, AWS IAM, Secrets Manager |
| Monitoring | Prometheus, Grafana, Alertmanager, CloudWatch |
| Project Management | Jira, Confluence |

## Target Repository Structure

```text
devops-shop/
├── .github/          # CI/CD and repository automation
├── app/              # Flask application
├── tests/            # Automated tests
├── infrastructure/   # Terraform infrastructure
├── automation/       # Ansible configuration
├── deployment/       # Helm and GitOps configurations
├── monitoring/       # Monitoring and alerting
├── scripts/          # Automation scripts
├── docs/             # Technical documentation
├── .gitignore
├── .gitattributes
├── CONTRIBUTING.md
├── SECURITY.md
└── README.md
```

The repository structure is implemented progressively
throughout the project lifecycle.

## Local Development

### Prerequisites

- Git
- Python 3.14
- Python venv module
- Pip

Linux or WSL2 is the reference development environment.

### Create the virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### Install dependencies

```bash
python -m pip install -r requirements-dev.txt
```

### Configure the environment

Create a local `.env` file based on `.env.example`.

Generate a local secret key using the following command:

```bash
(umask 077; python -c 'import secrets; from pathlib import Path; Path(".env").open("x").write(f"APP_ENV=development\nSECRET_KEY={secrets.token_hex(32)}\nDATABASE_URL=\n")')
```

The `.env` file must never be committed to Git.

The database URL can remain empty at this stage.

### Start the development server

```bash
FLASK_SKIP_DOTENV=1 APP_ENV=development python -m flask --app app run --debug
```

Access the application at:

http://localhost:5000

### Run automated tests

```bash
python -m pytest -v
```

### Production server validation

Gunicorn is the selected WSGI server for production deployments.

The following command starts a local validation instance
using a temporary secret key:

```bash
APP_ENV=production \
SECRET_KEY="$(python -c 'import secrets; print(secrets.token_hex(32))')" \
gunicorn --bind 127.0.0.1:8000 --workers 2 --access-logfile - wsgi:app
```

Access the application at:

http://localhost:8000

## Development Workflow

The project follows GitHub Flow:

- Protected main branch
- Temporary working branches
- Pull Requests
- Automated quality and security checks
- Squash or Rebase Merge

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines.

## Security

The project follows DevSecOps and least privilege principles.

Sensitive information must never be committed to the repository.

See [SECURITY.md](SECURITY.md) for security guidelines.

## Project Status

**Initial application foundation — Work in progress**

Implemented components:

- Modular Flask architecture
- Application Factory
- Initial Blueprint
- Environment-specific configuration
- Externalized secret management
- SQLAlchemy and Flask-Migrate preparation
- Initial HTML templates and CSS
- Gunicorn WSGI entry point
- Initial automated tests

Database connectivity, business features, containerization,
CI/CD pipelines and cloud infrastructure will be implemented
progressively.