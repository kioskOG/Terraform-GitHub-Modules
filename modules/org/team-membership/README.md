# GitHub Team Membership Module

This module manages membership assignments for GitHub Organization Teams. It maps users to existing teams and assigns their roles (member or maintainer).

## Features

- [x] **Bulk Management**: Assign multiple users to multiple teams in a single map.
- [x] **Role Support**: Supports both `member` and `maintainer` roles.
- [x] **Safe Resolution**: Validates roles and handles missing team IDs gracefully.

## Usage

### Terragrunt Configuration

```hcl
dependency "teams" {
  config_path = "../teams"
}

terraform {
  source = "...//modules/org/team-membership"
}

inputs = {
  team_ids = dependency.teams.outputs.team_ids

  team_members = {
    platform = {
      "alice" = "maintainer"
      "bob"   = "member"
    }
    devops = {
      "charlie" = "member"
    }
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | ~> 6.0 |

> [!IMPORTANT]
> **Permissions Requirements:**
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Members**.

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| team_members | Nested map of `{ team_slug = { username = role } }` | `map(map(string))` | yes |
| team_ids | Map of team slugs to GitHub IDs | `map(string)` | yes |
| region | AWS region for provider configuration | `string` | yes |

## Outputs

| Name | Description |
|------|-------------|
| memberships | Map of all created membership resources |

---
Managed by **GitHub Control Plane** Infrastructure.
