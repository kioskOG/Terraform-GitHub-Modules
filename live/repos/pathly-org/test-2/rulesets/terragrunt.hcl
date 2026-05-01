# live/repos/my-org/repo-a/rulesets/terragrunt.hcl

# inputs = {
#   protection_mode = "ruleset"  # Use modern rulesets
#   # OR
#   protection_mode = "legacy"   # Use traditional branch protection
# }


include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../../..//modules/repository/rulesets"
}

inputs = {
  protection_mode = "legacy"
  repository                  = "test-2"
  pattern                     = "main"
  required_approving_review_count = 1
  required_status_checks      = ["CI"]
  require_code_owner_reviews  = false

  allow_force_pushes = false

  allow_deletions = true
}
