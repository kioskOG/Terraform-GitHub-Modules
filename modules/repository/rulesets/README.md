# GitHub Repository Rulesets Module

This module manages GitHub Repository Rulesets, providing a modern way to enforce branch and tag protections across your repositories.

## Features

- [x] Branch protection via Rulesets
- [x] Pull Request requirements (approvals, code owners)
- [x] Dynamic Status Checks configuration
- [x] Signature requirements
- [x] Deletion and Force Push protections

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path   = find_in_parent_folders()
  expose = true
}

terraform {
  source = "../../../../../modules/repository/rulesets"
}

inputs = {
  repository                  = "my-repo-name"
  pattern                     = "main"
  required_approving_review_count = 1
  required_status_checks      = ["ci/build", "ci/test"]
  require_code_owner_reviews  = true
  require_signed_commits      = false
  allow_force_pushes          = false
  allow_deletions             = false
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | >= 6.0 |

> [!IMPORTANT]
> **GitHub Plan Requirements:**
> Repository Rulesets are a premium feature for private repositories.
> - **Public Repositories**: Available on all plans (including Free).
> - **Private Repositories**: Requires **GitHub Pro**, **Team**, or **Enterprise** plan.
>
> If you encounter a `403 Forbidden` error during apply, verify that your repository visibility and plan support this feature.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| repository | Repository name | `string` | n/a | yes |
| owner | GitHub org or user | `string` | n/a | yes |
| target | `branch` or `tag` | `string` | `"branch"` | no |
| enforcement | `active` or `evaluate` | `string` | `"active"` | no |
| pattern | Branch/Tag name pattern (e.g., `main` or `refs/heads/main`) | `string` | `"main"` | no |
| required_approving_review_count | Number of required approvals | `number` | `1` | no |
| require_code_owner_reviews | Require review from code owners | `bool` | `true` | no |
| required_status_checks | List of required status check contexts | `list(string)` | `[]` | no |
| require_signed_commits | Require verified signatures on commits | `bool` | `false` | no |
| allow_force_pushes | Allow force pushes (non-fast-forward) | `bool` | `false` | no |
| allow_deletions | Allow deletion of matching refs | `bool` | `false` | no |
| region | AWS region for provider configuration | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| ruleset_id | The ID of the created ruleset |

---
Managed by **GitHub Control Plane** Infrastructure.
