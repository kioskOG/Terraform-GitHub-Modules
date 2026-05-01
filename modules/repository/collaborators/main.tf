resource "github_repository_collaborator" "users" {
  for_each = var.users

  repository = var.repository
  username   = each.key
  permission = each.value
}

resource "github_team_repository" "teams" {
  for_each = var.teams

  team_id    = each.key
  repository = var.repository
  permission = each.value
}
