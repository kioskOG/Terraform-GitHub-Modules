# live/repos/pathly-org/test/secrets/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../../..//modules/repository/secrets"
}

inputs = {
  repository = "test"

  secret_region = "<REGION>"

  secrets = {
    SHORTURL_GENERATED_URL = {
      secret_arn = "arn:aws:secretsmanager:<REGION>:<Account_ID>:secret:dev/ui/Mysql-xxxxxx"
      key        = "SHORTURL_GENERATED_URL"
    }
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
