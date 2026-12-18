# Contributing to DevOps Shop

## 1. General Principles

DevOps Shop follows a DevSecOps approach based on:

- GitHub Flow
- Infrastructure as Code
- Configuration as Code
- GitOps
- Automation
- Reproducibility
- Least privilege
- Continuous improvement

All contributions must respect the project architecture,
security requirements and development conventions.

## 2. Branching Strategy

The project follows GitHub Flow.

- `main` is the protected default branch.
- All changes must be implemented in temporary branches.
- Direct pushes to `main` are prohibited.
- All changes must be submitted through a Pull Request.
- Temporary branches are deleted after merging.
- No permanent `develop` branch is used.

### Branch Naming Convention

```text
<type>/<jira-ticket>-<short-description>
```

| Type | Purpose |
| --- | --- |
| feature | New functionality |
| fix | Bug fix |
| hotfix | Urgent fix |
| chore | Maintenance and configuration |
| docs | Documentation |
| refactor | Code restructuring |
| test | Automated tests |

Examples:

```text
chore/DEVOPS-32-project-bootstrap
feature/DEVOPS-33-product-catalog
fix/DEVOPS-45-stock-validation
```

Branch names must be written in English and include
the corresponding Jira ticket reference.

## 3. Commit Convention

The project follows Conventional Commits,
extended with Jira ticket references.

### Format

```text
<type>(<scope>): <jira-ticket> <description>
```

| Type | Purpose |
| --- | --- |
| feat | New functionality |
| fix | Bug fix |
| docs | Documentation |
| style | Code formatting |
| refactor | Code restructuring |
| test | Automated tests |
| chore | Maintenance |
| ci | CI/CD configuration |
| build | Build system and dependencies |
| perf | Performance improvement |
| revert | Revert a previous change |

Examples:

```text
chore(repo): DEVOPS-32 initialize repository
docs(readme): DEVOPS-32 add project documentation
feat(catalog): DEVOPS-33 implement product listing
ci(terraform): DEVOPS-52 add infrastructure validation
```

Commit messages must be written in English,
remain concise and describe the actual change.

## 4. Development Workflow

1. Select the corresponding Jira ticket.
2. Update the ticket status to In Progress.
3. Synchronize the local main branch.
4. Create a temporary working branch.
5. Implement the required changes.
6. Run the available local tests.
7. Commit and push the changes.
8. Open a Pull Request.
9. Resolve review comments and failed checks.
10. Merge the Pull Request.
11. Delete the temporary branch.
12. Update the documentation.
13. Close the Jira ticket after validation.

## 5. Pull Requests

Pull Request titles follow the same naming convention
as commit messages.

Example:

```text
chore(repo): DEVOPS-32 initialize project repository
```

Each Pull Request must:

- Reference the corresponding Jira ticket.
- Describe the purpose of the changes.
- Explain the implementation when necessary.
- Provide relevant test results.
- Identify security or operational impacts.
- Resolve outstanding review conversations.
- Pass all required automated checks, once configured.

## 6. Merge Strategy

The following merge methods are allowed:

- Squash Merge: preferred method.
- Rebase Merge: alternative when individual commits
  should be preserved.

Merge commits are not allowed on the main branch.

The main branch must maintain a linear Git history.

## 7. Development Environment

Contributors may use their preferred operating system
and development tools, provided they comply with
the project requirements.

Docker and Docker Compose will provide a reproducible
application environment.

The reference development environment uses:

- Windows
- WSL2 Ubuntu
- Visual Studio Code
- Git
- Docker Desktop

The project must remain independent of any individual
developer workstation.

## 8. Security Requirements

Contributors must never commit:

- Passwords or API tokens
- Personal SSH keys
- AWS credentials
- Sensitive environment files
- Terraform state files
- Sensitive Kubernetes configuration files
- Production data

All contributions must comply with the project
security policy.

See [SECURITY.md](SECURITY.md) for additional information.

## 9. Documentation

Technical changes must be documented when they affect:

- Application behavior
- Infrastructure
- Configuration
- Deployment procedures
- Security
- Monitoring and operations

Documentation must remain consistent with the actual
implementation.

## 10. Continuous Integration

Automated quality and security controls will be
introduced progressively throughout the project.

Once implemented, required checks must pass before
changes can be merged into the main branch.