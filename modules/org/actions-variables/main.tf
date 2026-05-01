# Fetch Repository IDs dynamically
data "github_repository" "selected" {
  for_each  = toset(var.visibility == "selected" ? var.selected_repositories : [])
  full_name = "${var.org}/${each.value}"
}

locals {
  # Combine manual IDs with dynamically fetched ones
  all_selected_repository_ids = distinct(concat(
    var.selected_repository_ids,
    [for r in data.github_repository.selected : r.repo_id]
  ))
}

# Create Org Variables
resource "github_actions_organization_variable" "this" {
  for_each = var.variables

  variable_name = each.key
  visibility    = var.visibility
  value         = each.value

  selected_repository_ids = var.visibility == "selected" ? local.all_selected_repository_ids : null
}
