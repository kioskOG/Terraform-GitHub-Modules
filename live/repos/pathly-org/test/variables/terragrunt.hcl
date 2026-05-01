# live/repos/pathly-org/test/variables/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../../..//modules/repository/variables"
}

inputs = {
  repository = "test"

  variables = {
    APP_ENV        = "dev"
    LOG_LEVEL      = "info"
    API_BASE_URL   = "https://api.dev.example.com"
    FEATURE_FLAG_X = "true"
  }
}
