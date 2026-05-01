# live/orgs/pathly-org/actions-secrets/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../..//modules/org/actions-secrets"
}

inputs = {
  org           = "RG28bU"
  secret_region = "<REGION>"

  visibility = "selected"

  selected_repositories = [
    "infrastructure",
    "test"
  ]

  # You can still pass explicit IDs if needed
  selected_repository_ids = []

  secrets = {
    AUTH_SERVER_LOGIN_API = {
      secret_arn = "arn:aws:secretsmanager:<REGION>:<Account_ID>:secret:dev/ui/Mysql-xxxxxx"
      key        = "AUTH_SERVER_LOGIN_API"
    }
    SESSION_SECRET_KEY = {
      secret_arn = "arn:aws:secretsmanager:<REGION>:<Account_ID>:secret:dev/ui/Mysql-xxxxxx"
      key        = "SESSION_SECRET_KEY"
    }
  }
}
