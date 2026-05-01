# Top-level teams (no parent)
resource "github_team" "root" {
  for_each = { for k, v in var.teams : k => v if v.parent == null || v.parent == "" }

  name        = each.key
  description = each.value.description
  privacy     = each.value.privacy
}

# Child teams (1 level deep)
resource "github_team" "children" {
  for_each = { for k, v in var.teams : k => v if v.parent != null && v.parent != "" }

  name        = each.key
  description = each.value.description
  privacy     = each.value.privacy

  # We reference the root teams to avoid self-referential cycles
  parent_team_id = github_team.root[each.value.parent].id
}

