# GitHub Control Plane: Repository Structure

This document outlines the organization of the GitHub Control Plane repository. It follows a modular design where Terraform modules are decoupled from the live Terragrunt configurations.

## Directory Tree

```text
github-control-plane/
├── .github/                        # GitHub automation
│   └── workflows/
│       └── validate.yml            # CI validation (fmt, validate)
│
├── modules/                         # Reusable Terraform modules
│   ├── org/                        # Organization-level management
│   │   ├── actions-secrets/        # Org secrets (dynamic repo lookup)
│   │   ├── actions-variables/      # Org variables (dynamic repo lookup)
│   │   ├── org-settings/           # Profile, visibility, permissions
│   │   ├── teams/                  # Team hierarchy and creation
│   │   └── team-membership/        # User-to-team assignments
│   │
│   └── repository/                 # Repository-level management
│       ├── core/                   # Base repo creation
│       ├── rulesets/               # Branch protection rulesets
│       ├── secrets/                # Repo secrets (from AWS)
│       ├── variables/              # Repo variables
│       └── collaborators/          # User and team access
│
├── live/                           # Execution layer (Terragrunt)
│   ├── env.yaml                    # Global environment variables
│   ├── repo.hcl                    # Default repo settings
│   ├── terragrunt.hcl              # Root Terragrunt configuration
│   │
│   ├── orgs/                       # Organization configurations
│   │   └── pathly-org/
│   │       ├── actions-secrets/
│   │       ├── actions-variables/
│   │       ├── org-settings/
│   │       ├── team-membership/
│   │       └── teams/
│   │
│   └── repos/                      # Repository configurations
│       └── pathly-org/
│           └── test/
│               ├── collaborators/
│               ├── secrets/
│               ├── variables/
│               └── terragrunt.hcl
│
├── docs/                           # Documentation
│   ├── architecture.md             # Design and flow
│   ├── onboarding.md               # User guide (coming soon)
│   └── module-specs/               # Detailed API specs
│
├── scripts/                        # Utility scripts
│   ├── import/                     # Importing existing resources
│   └── bootstrap/                  # Creating new repos/orgs
│
├── Makefile                        # Shorthand for common operations
├── README.md                       # Main project documentation
└── .gitignore                      # Git exclusion rules
```

## Core Components

### 1. Modules (`/modules`)
Standard Terraform modules that define the "how." They are versioned and reusable. They should not contain environment-specific data.

### 2. Live Configuration (`/live`)
Terragrunt configurations that define the "what." This is where you specify the values for your organization and repositories.

### 3. Documentation (`/docs`)
Architectural overviews and guides for using the platform.

### 4. Tooling (`Makefile` / `scripts`)
Automation to simplify formatting, validation, and bootstrapping.