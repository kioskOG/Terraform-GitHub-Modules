# Core Repository Module

This module is responsible for the core creation and management of a GitHub repository.

## Usage

```hcl
module "repository" {
  source = "path/to/modules/repository/core"

  name        = "my-repo"
  owner       = "my-org"
  description = "My awesome repository"
  visibility  = "private"
}
```

## Requirements

- Terraform >= 1.0.0
- GitHub Provider >= 5.0

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Repository name | `string` | n/a | yes |
| owner | GitHub org or user | `string` | n/a | yes |
| description | Repository description | `string` | `""` | no |
| visibility | `public`, `private`, or `internal` | `string` | `"private"` | no |
| topics | List of repository topics | `list(string)` | `[]` | no |
| region | AWS region (for backend context) | `string` | n/a | yes |

*(See variables.tf for full list of inputs)*

## Outputs

| Name | Description |
|------|-------------|
| repo_name | The name of the repository |
| repo_full_name | Full name of the repository |
| html_url | URL to the repository |
