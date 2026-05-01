# GitHub Organization Actions Variables Module

This module manages GitHub Actions organization-level variables with dynamic repository access resolution.

## Features

- [x] **Dynamic Repo Resolution**: Resolve repository names (slugs) to IDs automatically.
- [x] **Visibility Control**: Supports `all`, `private`, and `selected` visibility modes.
- [x] **Bulk Management**: Define multiple variables in a single map.

## Usage

### Terragrunt Configuration

```hcl
terraform {
  source = "...//modules/org/actions-variables"
}

inputs = {
  org                   = "my-org"
  visibility            = "selected"
  selected_repositories = ["infrastructure", "test"]

  variables = {
    ENVIRONMENT = "production"
    LOG_LEVEL   = "info"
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
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Organization Actions Variables**.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| org | GitHub organization name | `string` | n/a | yes |
| visibility | `all`, `private`, or `selected` | `string` | `private` | no |
| selected_repositories | List of repository names (for `selected` visibility) | `list(string)` | `[]` | no |
| variables | Map of variable names to values | `map(string)` | n/a | yes |
| region | AWS region for provider | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| variable_names | List of created variable names |

---
Managed by **GitHub Control Plane** Infrastructure.
