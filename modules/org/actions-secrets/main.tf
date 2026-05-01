# Fetch Repository IDs dynamically
data "github_repository" "selected" {
  for_each  = toset(var.visibility == "selected" ? var.selected_repositories : [])
  full_name = "${var.org}/${each.value}"
}

# Fetch Secrets from AWS
data "aws_secretsmanager_secret_version" "this" {
  for_each = toset([for s in var.secrets : s.secret_arn])

  provider  = aws.secrets
  secret_id = each.value
}

# decode and prepare secrets
locals {
  secret_data = {
    for arn, data in data.aws_secretsmanager_secret_version.this :
    arn => jsondecode(data.secret_string)
  }

  # Combine manual IDs with dynamically fetched ones
  all_selected_repository_ids = distinct(concat(
    var.selected_repository_ids,
    [for r in data.github_repository.selected : r.repo_id]
  ))
}


# Create Org Secrets
resource "github_actions_organization_secret" "this" {
  for_each = var.secrets

  secret_name = each.key
  visibility  = var.visibility

  value = try(
    local.secret_data[each.value.secret_arn][each.value.key],
    null
  )

  lifecycle {
    # Prevent creating secrets with empty values which might happen if AWS secret is misconfigured
    precondition {
      condition     = try(local.secret_data[each.value.secret_arn][each.value.key], "") != ""
      error_message = "The secret value for '${each.key}' (key: ${each.value.key}) is empty or missing in AWS Secrets Manager."
    }
  }
}

# Manage repository access for 'selected' visibility (Replacement for deprecated field)
resource "github_actions_organization_secret_repositories" "this" {
  for_each = var.visibility == "selected" ? var.secrets : {}

  secret_name             = github_actions_organization_secret.this[each.key].secret_name
  selected_repository_ids = local.all_selected_repository_ids
}

