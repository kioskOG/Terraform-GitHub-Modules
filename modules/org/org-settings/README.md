# GitHub Organization Settings Module

This module manages GitHub Organization-level settings, such as default repository permissions, member creation rights, and organization profile information.

## Features

- [x] Organization Profile: Update company, blog, and location.
- [x] Repository Permissions: Manage default repository permissions (read/write/admin/none).
- [x] Member Rights: Control whether members can create public, private, or internal repositories, and whether they can create GitHub Pages or fork private repositories.

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "...//modules/org/org-settings"
}

inputs = {
  name  = "my-org"

  billing_email = "admin@example.com"
  company       = "Example Corp"
  location      = "San Francisco, CA"

  default_repository_permission = "read"

  members_can_create_repositories         = true
  members_can_create_private_repositories = true
  members_can_create_public_repositories  = true
  members_can_create_pages                = false
  members_can_fork_private_repositories   = false
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0.0 |
| github | >= 5.0 |

> [!IMPORTANT]
> **Permissions Requirements:**
> **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Organization administration**.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | GitHub organization name | `string` | n/a | yes |
| billing_email | Billing email address | `string` | `null` | no |
| company | Company name | `string` | `null` | no |
| blog | Blog URL | `string` | `null` | no |
| location | Location | `string` | `null` | no |
| default_repository_permission | `read`, `write`, `admin`, or `none` | `string` | `"read"` | no |
| members_can_create_repositories | Allow members to create repositories | `bool` | `false` | no |
| members_can_create_private_repositories | Allow members to create private repos | `bool` | `false` | no |
| members_can_create_public_repositories | Allow members to create public repos | `bool` | `false` | no |
| members_can_create_pages | Allow members to create pages | `bool` | `false` | no |
| members_can_fork_private_repositories | Allow members to fork private repos | `bool` | `false` | no |
| region | AWS region for default provider (passed from root) | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| org_name | The name of the organization managed |

---
Managed by **GitHub Control Plane** Infrastructure.
