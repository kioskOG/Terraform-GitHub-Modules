output "secret_names" {
  value = keys(var.secrets)
}

# Map for outputs

locals {
  secret_arns = {
    for k, v in github_actions_organization_secret.this : k => v.id
  }
}
