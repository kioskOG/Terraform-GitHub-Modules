# GitHub Repository Secrets Module

This module manages GitHub Repository Actions Secrets by fetching sensitive data from **AWS Secrets Manager** and injecting it into GitHub.

## Features

- [x] Multi-Secret Support: Fetch from multiple AWS Secrets Manager ARNs in a single module call.
- [x] Cross-Region Support: Fetch secrets from a different AWS region than your main infrastructure.
- [x] JSON Mapping: Map specific keys from an AWS JSON secret blob to unique GitHub secret names.
- [x] Secure: Secrets are passed directly to GitHub without being stored in local plaintext files (though they are stored in the Terraform state).

## Usage

### Terragrunt Configuration

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "...//modules/repository/secrets"
}

inputs = {
  repository    = "my-repo"
  secret_region = "ap-southeast-1" # Region where AWS Secrets are stored

  secrets = {
    # GitHub Secret Name = { AWS Source ARN, AWS JSON Key }
    DATABASE_URL = {
      secret_arn = "arn:aws:secretsmanager:ap-southeast-1:123456789012:secret:app/db-creds-abc"
      key        = "url"
    }
    API_TOKEN = {
      secret_arn = "arn:aws:secretsmanager:ap-southeast-1:123456789012:secret:common/tokens-xyz"
      key        = "api_key"
    }
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.12.2 |
| github | >= 6.0 |
| aws | 5.2.0 |

> [!IMPORTANT]
> **Permissions Requirements:**
> 1. **AWS**: The IAM role running Terraform must have `secretsmanager:GetSecretValue` and `secretsmanager:DescribeSecret` permissions for the specified ARNs.
> 2. **GitHub**: The GitHub App or Token must have **Read & Write** permissions for **Actions Secrets**.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| repository | GitHub repository name | `string` | n/a | yes |
| secret_region | AWS region for Secrets Manager | `string` | n/a | yes |
| secrets | Map of GitHub secret name -> {secret_arn, key} | `map(object)` | `{}` | yes |
| region | AWS region for default provider (passed from root) | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| secret_names | List of secret names created in GitHub |

---
Managed by **GitHub Control Plane** Infrastructure.
