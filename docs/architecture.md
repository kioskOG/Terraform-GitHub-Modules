# Architecture: GitHub Control Plane

This document describes the architectural design of the GitHub Control Plane, which manages the organization's infrastructure-as-code (IaC).

## Design Philosophy

1.  **Centralization**: All GitHub resources (org settings, teams, repos, secrets) are managed in this single repository to ensure consistency and auditability.
2.  **Modularity**: Highly reusable Terraform modules are separated from the live configuration. Each module has a single responsibility (e.g., managing teams, managing secrets).
3.  **DRY (Don't Repeat Yourself)**: Terragrunt is used to avoid duplicating provider configurations, backend settings, and common variables.
4.  **Dynamic Discovery**: Modules are designed to resolve references (like repository names to IDs) dynamically, making the user configuration human-readable.

## Component Flow

```mermaid
graph TD
    A[Terragrunt Live Config] --> B[Terraform Modules]
    B --> C[GitHub API]
    B --> D[AWS Secrets Manager]
    A --> E[S3 Remote State]
    A --> F[DynamoDB Lock]
```

## Module Taxonomy

### Organization Modules
- **teams**: Manages the team hierarchy.
- **team-membership**: Assigns users to teams (depends on `teams`).
- **actions-secrets**: Manages org-level secrets with dynamic repo lookup.
- **actions-variables**: Manages org-level variables with dynamic repo lookup.

### Repository Modules
- **core**: Creates the base repository and settings.
- **rulesets**: Manages modern branch protection rules.
- **collaborators**: Manages direct user/team access to specific repos.

## Security & Authentication

- **Machine Identity**: The system uses a **GitHub App** for authentication, which is more secure than personal access tokens (PATs).
- **Secrets Management**: Sensitive values are NEVER stored in this repository. They are fetched dynamically from **AWS Secrets Manager** at runtime.
- **Least Privilege**: The GitHub App permissions are scoped only to the necessary resources.
