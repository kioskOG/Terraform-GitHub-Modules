# GitHub Repository Collaborators Module

This module manages GitHub Repository Collaborators (users) and Team access.

## Features

- [x] User Management: Add individual users with specific permissions.
- [x] Team Management: Grant teams access to repositories.
- [x] Permission Levels: Supports `pull`, `push`, `maintain`, `triage`, and `admin`.

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "...//modules/repository/collaborators"
}

inputs = {
  repository = "my-repo"

  users = {
    "octocat" = "push"
    "defunkt" = "pull"
  }

  teams = {
    "frontend-devs" = "push"
    "security-admins" = "admin"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | >= 5.0 |

> [!IMPORTANT]
> **Permissions Requirements:**
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Administration** and **Members** (for teams).

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| repository | GitHub repository name | `string` | n/a | yes |
| users | Map of username -> permission | `map(string)` | `{}` | no |
| teams | Map of team_slug -> permission | `map(string)` | `{}` | no |
| region | AWS region for default provider (passed from root) | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| collaborator_users | List of users added as collaborators |
| collaborator_teams | List of teams granted access |

---
Managed by **GitHub Control Plane** Infrastructure.
