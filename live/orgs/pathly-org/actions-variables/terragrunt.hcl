# live/orgs/pathly-org/actions-variables/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../..//modules/org/actions-variables"
}

inputs = {
  org        = "RG28bU"
  visibility = "selected"

  region = "ap-southeast-1"

  selected_repositories = [
    "infrastructure",
    "test"
  ]

  variables = {
    # DB Config
    DB_HOST       = "localhost"
    DB_PORT       = "12345"
    DB_USER       = "admin"
    SESSION_DB    = "test"
    CONTACT_DB    = "test"
    NOTIFICATION_DB = "test"

    # Email Config
    EMAIL_HOST = "smtp.example.com"
    EMAIL_PORT = "587"
    EMAIL_USER = "test"
    EMAIL_PASS = "test"
    EMAIL_FROM = "[EMAIL_ADDRESS]"

    # API Config
    API_BASE_URL = "https://api.pathly.ai"

    # Payment Config
    PAYMENT_GATEWAY_URL     = "https://api.stripe.com"
    STRIPE_SUCCESS_URL = "https://app.pathly.ai/payment-success"
    STRIPE_CANCEL_URL  = "https://app.pathly.ai/payment-failed"

    # Session Config
    SESSION_COOKIE_DOMAIN = ".pathly.ai"
    SESSION_COOKIE_PATH   = "/"

    # Feature Flags
    ENABLE_PAYMENT     = "true"
    ENABLE_EMAIL_NOTIF = "true"

    # Logging
    LOG_LEVEL = "info"
  }
}
