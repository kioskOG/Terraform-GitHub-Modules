# GitHub Organization Actions Secrets Module

This module manages GitHub Actions organization-level secrets, fetching values from AWS Secrets Manager and dynamically resolving repository access.

## Features

- [x] **AWS Integration**: Fetches secret values securely from AWS Secrets Manager.
- [x] **Dynamic Repo Resolution**: Resolve repository names (slugs) to IDs automatically.
- [x] **Visibility Control**: Supports `all`, `private`, and `selected` visibility modes.
- [x] **Safety Checks**: Prevents creation of empty secrets via Terraform preconditions.

## Usage

### Terragrunt Configuration

```hcl
terraform {
  source = "...//modules/org/actions-secrets"
}

inputs = {
  org           = "my-org"
  visibility    = "selected"
  selected_repositories = ["infrastructure", "web-app"]

  secrets = {
    DATABASE_URL = {
      secret_arn = "arn:aws:secretsmanager:..."
      key        = "url"
    }
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | ~> 6.0 |
| aws | ~> 5.0 |

> [!IMPORTANT]
> **Permissions Requirements:**
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Organization Actions Secrets**.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| org | GitHub organization name | `string` | n/a | yes |
| visibility | `all`, `private`, or `selected` | `string` | `private` | no |
| selected_repositories | List of repository names (for `selected` visibility) | `list(string)` | `[]` | no |
| secrets | Map of secret name to `{ secret_arn, key }` | `map(object)` | n/a | yes |
| region | AWS region for provider | `string` | n/a | yes |
| secret_region | AWS region where secrets are stored | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| secret_names | List of created secret names |

---
Managed by **GitHub Control Plane** Infrastructure.
