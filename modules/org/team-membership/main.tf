locals {
  # Convert the nested map into a flat list of membership objects
  memberships = flatten([
    for team_slug, users in var.team_members : [
      for username, role in users : {
        team_slug = team_slug
        username  = username
        role      = role
        # Safely get the team ID or null if not found
        team_id   = try(var.team_ids[team_slug], null)
      }
    ]
  ])

  # Create a unique map for for_each, ensuring we only include valid team IDs
  membership_map = {
    for m in local.memberships :
    "${m.team_slug}/${m.username}" => m
    if m.team_id != null
  }
}

resource "github_team_membership" "members" {
  for_each = local.membership_map

  team_id  = each.value.team_id
  username = each.value.username
  role     = each.value.role
}
