# Security Policy

## 1. Security Principles

DevOps Shop follows a DevSecOps approach based on:

- Security by design
- Least privilege
- Defense in depth
- Infrastructure as Code
- Automated security controls
- Continuous vulnerability management

Security is integrated throughout the project lifecycle.

## 2. Supported Versions

DevOps Shop is currently under initial development.

No production release is officially supported at this stage.

Supported versions will be defined once the first stable
release becomes available.

## 3. Secrets Management

The following information must never be committed
to the repository:

- Passwords
- API keys and access tokens
- AWS credentials
- Personal SSH keys
- Private certificates
- Sensitive environment variables
- Terraform state files
- Sensitive Kubernetes credentials
- Production data

Environment template files must contain placeholders
or non-sensitive example values only.

The target architecture relies on:

- AWS Secrets Manager
- AWS KMS
- GitHub Actions Secrets when required
- External Secrets Operator
- Temporary AWS credentials through OIDC

## 4. Access Management

Access management follows the principle of least privilege.

The reference development environment uses SSH
authentication with an Ed25519 key protected by a passphrase.

Personal SSH keys must remain outside the repository.

The target AWS infrastructure will use:

- IAM roles and policies
- Temporary credentials
- GitHub OIDC authentication
- AWS Systems Manager for instance administration

Permanent AWS access keys should be avoided.

## 5. Repository Protection

The main branch is protected through GitHub Rulesets.

The following protections are configured:

- Mandatory Pull Requests
- Linear Git history
- Prevention of force pushes
- Prevention of branch deletion
- Mandatory resolution of review conversations
- Restricted merge methods

Automated quality and security checks will be made
mandatory progressively as CI/CD pipelines become available.

## 6. Dependency Security

The repository uses the following GitHub security features:

- Dependency Graph
- Dependabot Alerts
- Dependabot Security Updates
- Malware Alerts

Automated dependency version updates will be introduced
through a version-controlled Dependabot configuration.

## 7. Secret Detection

The repository uses:

- GitHub Secret Scanning
- GitHub Push Protection
- Git exclusion rules through .gitignore

Additional automated secret detection controls
will be introduced in CI/CD pipelines.

These mechanisms do not replace manual verification
before committing sensitive changes.

## 8. CI/CD Security

GitHub Actions is configured according to
the principle of least privilege.

The following security controls are configured:

- Read-only default workflow permissions
- Restricted third-party actions
- Full-length commit SHA pinning
- Approval of external contributor workflows
- Restricted automated Pull Request creation

The target CI/CD pipelines will progressively include:

- Automated unit and integration tests
- Code coverage analysis
- SonarQube Cloud analysis
- Quality Gate enforcement
- Trivy vulnerability scanning
- Secret detection
- Infrastructure security validation

## 9. Reporting a Vulnerability

Security vulnerabilities must not be reported
through public Pull Requests or public discussions.

Please use the GitHub private vulnerability
reporting feature available from the Security tab
of the repository.

Vulnerability reports should include:

- A description of the vulnerability
- Affected components
- Steps to reproduce the issue
- Potential impact
- Suggested remediation, if available

Sensitive credentials must not be included in reports.

## 10. Security Incident Management

If a security incident is identified:

1. Assess the affected components.
2. Contain the incident.
3. Revoke or rotate compromised credentials.
4. Identify the root cause.
5. Implement corrective measures.
6. Validate the remediation.
7. Document the incident and lessons learned.

Deleting a sensitive file from the repository
does not remove it from Git history.

## 11. Continuous Improvement

Security controls and policies will evolve
throughout the project lifecycle.

This document must remain consistent with
the actual implementation and validated security controls.