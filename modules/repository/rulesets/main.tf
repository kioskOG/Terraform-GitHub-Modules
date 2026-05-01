locals {
  use_ruleset = var.protection_mode == "ruleset"
}

resource "github_branch_protection" "this" {
  count = local.use_ruleset ? 0 : 1

  repository_id = var.repository
  pattern       = var.pattern

  required_pull_request_reviews {
    required_approving_review_count = var.required_approving_review_count
    require_code_owner_reviews      = var.require_code_owner_reviews
  }

  dynamic "required_status_checks" {
    for_each = length(var.required_status_checks) > 0 ? [1] : []
    content {
      strict   = true
      contexts = var.required_status_checks
    }
  }

  allows_force_pushes = var.allow_force_pushes
  allows_deletions    = var.allow_deletions
}

resource "github_repository_ruleset" "branch_protection" {
  name        = "branch-protection"
  repository  = var.repository
  target      = var.target
  enforcement = var.enforcement

  conditions {
    ref_name {
      include = [var.pattern]
      exclude = []
    }
  }

  rules {

    # Pull request rules
    pull_request {
      required_approving_review_count = var.required_approving_review_count
      require_code_owner_review       = var.require_code_owner_reviews
    }

    # Status checks
    required_status_checks {
      dynamic "required_check" {
        for_each = var.required_status_checks
        content {
          context = required_check.value
        }
      }
    }

    # Commit rules
    required_signatures = var.require_signed_commits

    # Basic protections
    deletion         = var.allow_deletions
    non_fast_forward = var.allow_force_pushes

  }
}
