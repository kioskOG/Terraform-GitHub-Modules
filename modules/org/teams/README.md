# GitHub Organization Teams Module

This module manages GitHub Organization Teams and their hierarchy.

## Features

- [x] Team Creation: Create teams with descriptions and privacy settings.
- [x] Nested Teams: Support for parent-child team relationships (up to 2 levels).
- [x] Bulk Management: Define multiple teams in a single map.

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "...//modules/org/teams"
}

inputs = {
  teams = {
    platform = {
      description = "Platform Infrastructure Team"
    }
    devops = {
      description = "DevOps Sub-team"
      parent      = "platform"
    }
    backend = {
      description = "Backend Engineering"
    }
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
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Members** (which includes teams).

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| teams | Map of team definitions | `map(object)` | n/a | yes |
| region | AWS region for default provider (passed from root) | `string` | n/a | yes |

### Team Object Structure
| Field | Description | Type | Default |
|-------|-------------|------|---------|
| description | Team description | `string` | `""` |
| privacy | `closed` (visible) or `secret` | `string` | `"closed"` |
| parent | Key of the parent team in the same map | `string` | `null` |

## Outputs

| Name | Description |
|------|-------------|
| team_ids | Map of team keys to GitHub IDs |
| team_slugs | Map of team keys to GitHub slugs |

---
Managed by **GitHub Control Plane** Infrastructure.
