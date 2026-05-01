# GitHub Repository Module

This module manages GitHub repositories with standardized configurations, including branch protection (default branch), topics, and visibility.

## Features

- [x] Repository creation (Public/Private/Internal)
- [x] Template-based repository creation
- [x] Default branch management
- [x] Standardized merge strategies (Squash merge enabled by default)
- [x] Automated initialization (Auto-init)
- [x] Topic management

## Usage

### Terragrunt Configuration

To use this module in a Terragrunt project, you can reference it as follows:

```hcl
include "root" {
  path   = find_in_parent_folders()
  expose = true
}

terraform {
  source = "../../../..//modules/repository/core"
}

inputs = {
  name        = "my-new-repo"
  description = "Managed by GitHub Control Plane"
  visibility  = "private"
  topics      = ["platform", "terraform", "github"]
  
  # Optional: use a template
  template = {
    owner      = "pathly-org"
    repository = "terraform-template"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| github | >= 5.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Repository name | `string` | n/a | yes |
| owner | GitHub org or user | `string` | n/a | yes |
| description | Repository description | `string` | `""` | no |
| visibility | `public`, `private`, or `internal` | `string` | `"private"` | no |
| topics | List of repository topics | `list(string)` | `[]` | no |
| default_branch | Default branch name | `string` | `"main"` | no |
| has_issues | Enable GitHub issues | `bool` | `true` | no |
| has_projects | Enable GitHub projects | `bool` | `false` | no |
| has_wiki | Enable GitHub wiki | `bool` | `false` | no |
| allow_merge_commit | Allow merge commits | `bool` | `false` | no |
| allow_squash_merge | Allow squash merging | `bool` | `true` | no |
| allow_rebase_merge | Allow rebase merging | `bool` | `false` | no |
| delete_branch_on_merge | Delete branch after merge | `bool` | `true` | no |
| auto_init | Automatically initialize the repo | `bool` | `true` | no |
| archived | Archive the repository | `bool` | `false` | no |
| template | Template repository configuration | `object({owner, repository})` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| repo_name | The name of the repository |
| repo_full_name | Full name of the repository (owner/name) |
| html_url | URL to the repository on GitHub |

---
Managed by **GitHub Control Plane** Infrastructure.
