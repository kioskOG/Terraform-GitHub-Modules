# GitHub Control Plane

This repository provides a centralized infrastructure-as-code (IaC) control plane for managing GitHub organizations, repositories, and permissions using Terraform and Terragrunt.

## Project Structure

```text
github-control-plane/
├── live/               # Terragrunt live environments
│   ├── env.yaml        # Environment-specific variables
│   ├── repo.hcl        # Default repository settings
│   ├── terragrunt.hcl  # Root Terragrunt configuration
│   └── repos/          # Repository definitions (organized by org/user)
└── modules/            # Reusable Terraform modules
    ├── org/            # Modules for GitHub organization management
    │   ├── actions-secrets/ # Org-level secrets (dynamic repo lookup)
    │   ├── actions-variables/ # Org-level variables (dynamic repo lookup)
    │   ├── org-settings/ # Organization profile and permissions
    │   ├── team-membership/ # Assigning users to teams
    │   └── teams/      # Organization teams and hierarchy
    └── repository/     # Modules for GitHub repository management
        ├── core/       # Base repository creation
        ├── rulesets/   # Modern branch protection rulesets
        ├── secrets/    # GitHub Actions secrets (from AWS Secrets Manager)
        ├── variables/  # GitHub Actions variables
        └── collaborators/ # Repository collaborators and team access
```

## Getting Started

### Performance & Caching

To optimize execution speed and reduce disk usage, this project implements a centralized caching strategy in the root `terragrunt.hcl`:

- **Terragrunt Cache**: All downloaded modules are stored in a centralized `.terragrunt-cache` directory at the root, instead of being duplicated in every sub-folder.
- **Terraform Provider Cache**: Large provider binaries (GitHub, AWS) are stored in `.terraform.d/plugin-cache`. This avoids re-downloading them for every repository, saving significant time and bandwidth.

> [!NOTE]
> The provider cache directory must exist on the filesystem for Terraform to use it. It is automatically managed at the root level of the `live/` directory.

```bash
mkdir -p .terraform.d/plugin-cache

# Delete the cache if you want to force a re-download of the providers
rm -rvf .terrag*
```

### Prerequisites
1. **GitHub App**: You must have a GitHub App installed in your organization with appropriate permissions.
2. **Environment Variables**: Export the following variables to authenticate with GitHub:
   ```bash
   export GITHUB_APP_ID=<your-app-id>
   export GITHUB_INSTALLATION_ID=<your-installation-id>
   export GITHUB_APP_PEM_FILE=path/to/your/app-private-key.pem
   ```

> [!IMPORTANT]
> ### GitHub App Permissions
>
> To manage the resources in this repository, your GitHub App must have the following permissions:
>

| Permission | Access | Resources |
| :--- | :--- | :--- |
| **Administration** | Read & Write | Repository creation, deletion, settings, teams, and collaborators |
| **Actions** | Read & Write | Workflows, workflow runs and artifacts |
| **Contents** | Read & Write | Repository contents, branches |
| **Metadata** | Read-Only | Basic Repo Info (Mandatory) |
| **Secrets** | Read & Write | Repo-level Secrets |
| **Variables** | Read & Write | Repo-level Variables |
| **Organization Members** | Read & Write | Teams, Team Memberships |
| **Organization Administration** | Read & Write | Organization settings |
| **Organization Actions Secrets** | Read & Write | Org-level Secrets |
| **Organization Actions Variables** | Read & Write | Org-level Variables |

### State Management

The infrastructure state is stored in AWS S3 with DynamoDB locking. 
The bucket name follows the pattern: `github-control-plane-terraform-state`.

---

## Managing Resources

### 1. Adding a Repository
Create a directory under `live/repos/<org>/<repo-name>/` with a `terragrunt.hcl` pointing to `modules/repository/core`.

### 2. Adding Rulesets
Create a `rulesets` subdirectory under your repository path (`live/repos/<org>/<repo-name>/rulesets/`) with a `terragrunt.hcl` pointing to `modules/repository/rulesets`.

### 3. Managing Variables (Repository Level)
Create a `variables` subdirectory under `live/repos/<org>/<repo-name>/variables/`.

### 4. Managing Collaborators
Create a `collaborators` subdirectory under `live/repos/<org>/<repo-name>/collaborators/`.

### 5. Managing Secrets (Repository Level)
Create a `secrets` subdirectory under `live/repos/<org>/<repo-name>/secrets/`.

### 6. Managing Organization Settings
Create a subdirectory under `live/orgs/<org>/org-settings/`.

### 7. Managing Teams (Hierarchy)
Create a subdirectory under `live/orgs/<org>/teams/`.

### 8. Managing Team Membership
Create a subdirectory under `live/orgs/<org>/team-membership/`. This module assigns users to teams defined in the `teams` module.

Example `team-membership/terragrunt.hcl`:
```hcl
dependency "teams" {
  config_path = "../teams"
}

inputs = {
  team_ids = dependency.teams.outputs.team_ids
  team_members = {
    platform = {
      "kioskOG" = "maintainer"
    }
    devops = {
      "kioskOG" = "maintainer"
    }
  }
}
```

### 9. Managing Organization Secrets
Create a subdirectory under `live/orgs/<org>/actions-secrets/`. This module supports dynamic repository lookup by name.

Example `actions-secrets/terragrunt.hcl`:
```hcl
inputs = {
  org           = "pathly-org"
  visibility    = "selected"
  selected_repositories = ["infrastructure", "web-app"]
  secrets = {
    GLOBAL_API_KEY = {
      secret_arn = "arn:aws:secretsmanager:ap-southeast-1:xxx:secret:global"
      key        = "API_KEY"
    }
  }
}
```

### 10. Managing Organization Variables
Create a subdirectory under `live/orgs/<org>/actions-variables/`.

Example `actions-variables/terragrunt.hcl`:
```hcl
inputs = {
  org                   = "pathly-org"
  visibility            = "selected"
  selected_repositories = ["infrastructure", "test"]
  variables = {
    ENVIRONMENT = "production"
    LOG_LEVEL   = "info"
  }
}
```

---

## Operations

1. Navigate to the desired folder in `live/`.
2. Run `terragrunt plan` to preview changes.
3. Run `terragrunt apply` to execute changes.
