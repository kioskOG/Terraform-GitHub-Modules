output "memberships" {
  value = {
    for k, v in github_team_membership.members :
    k => {
      team = v.team_id
      user = v.username
      role = v.role
    }
  }
}
