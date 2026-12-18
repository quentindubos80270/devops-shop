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

**Initial development — Work in progress**

The application, infrastructure and CI/CD pipelines
are currently under development.

Installation, deployment and operational instructions
will be added as the corresponding components become available.