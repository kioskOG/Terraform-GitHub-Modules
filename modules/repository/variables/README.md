# GitHub Repository Variables Module

This module manages GitHub Repository Actions Variables.

## Features

- [x] Bulk Management: Define multiple variables in a single map.
- [x] Standardized: Ensures all variables are consistently applied across repositories.

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "...//modules/repository/variables"
}

inputs = {
  repository = "my-repo"

  variables = {
    ENVIRONMENT = "production"
    API_ENDPOINT = "https://api.example.com"
    DEBUG        = "false"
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
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Actions Variables**.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| repository | GitHub repository name | `string` | n/a | yes |
| variables | Map of variable name -> value | `map(string)` | `{}` | yes |
| region | AWS region for default provider (passed from root) | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| variable_names | List of variable names created in GitHub |

---
Managed by **GitHub Control Plane** Infrastructure.
