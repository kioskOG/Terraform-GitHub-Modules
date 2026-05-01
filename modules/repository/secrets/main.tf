data "aws_secretsmanager_secret_version" "this" {
  for_each  = toset([for s in var.secrets : s.secret_arn])
  provider  = aws.secrets
  secret_id = each.value
}

locals {
  secret_data = {
    for arn, data in data.aws_secretsmanager_secret_version.this :
    arn => jsondecode(data.secret_string)
  }
}

resource "github_actions_secret" "this" {
  for_each = var.secrets

  repository  = var.repository
  secret_name = each.key

  value = try(
    local.secret_data[each.value.secret_arn][each.value.key], ""
  )
}
