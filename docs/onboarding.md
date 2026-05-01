# Onboarding: GitHub Control Plane

Welcome to the GitHub Control Plane! This guide will help you get started with managing our GitHub organization and repositories using Infrastructure-as-Code (IaC).

## 1. Prerequisites

Before you begin, ensure you have the following tools installed:

- **Terraform**: `>= 1.12.2`
- **Terragrunt**: `>= 0.36.0`
- **AWS CLI**: For authentication with the remote state backend.

### Environment Setup
You must export the following environment variables to authenticate with the GitHub App:

```bash
export GITHUB_APP_ID="your-app-id"
export GITHUB_INSTALLATION_ID="your-installation-id"
export GITHUB_APP_PEM_FILE="path/to/private-key.pem"
```

## 2. Common Workflows

### Creating a New Repository
1.  Navigate to `live/repos/pathly-org/`.
2.  Create a new directory for the repository (e.g., `my-new-service`).
3.  Create a `terragrunt.hcl` inside that directory.
4.  Reference the `repository/core` module:

```hcl
include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../../..//modules/repository/core"
}

inputs = {
  name        = "my-new-service"
  description = "A new service managed by IaC"
  visibility  = "private"
}
```

### Adding a User to a Team
To assign memberships, update the `live/orgs/pathly-org/team-membership/terragrunt.hcl` file.

```hcl
inputs = {
  team_members = {
    platform = {
      "new-user" = "member"
    }
  }
}
```

### Managing Organization Secrets
To add a secret available to multiple repositories:
1.  Add the secret to **AWS Secrets Manager** (in the correct region).
2.  Update `live/orgs/pathly-org/actions-secrets/terragrunt.hcl`.
3.  Specify which repositories should have access.

```hcl
secrets = {
  NEW_API_KEY = {
    secret_arn = "arn:aws:secretsmanager:..."
    key        = "api_key"
  }
}
selected_repositories = ["infrastructure", "my-new-service"]
```

## 3. The Development Process

### Step 1: Format and Validate
Before committing, always run:
```bash
make fmt
make validate
```

### Step 2: Preview Changes
Run a plan to see what will happen:
```bash
terragrunt plan
```

### Step 3: Create a Pull Request
Submit your changes via a PR. The **CI Validation** workflow will automatically check your HCL formatting and syntax.

## 4. Troubleshooting

- **"Module not found"**: Run `make clean` to clear the `.terragrunt-cache` and try again.
- **"Permission Denied"**: Ensure your GitHub App has the correct permissions (see root README) and your `GITHUB_APP_PEM_FILE` path is correct.
- **"State Lock"**: If a previous run crashed, you may need to manually release the lock in the DynamoDB table.

---
For more details on the system design, see the **[Architecture Guide](./architecture.md)**.
