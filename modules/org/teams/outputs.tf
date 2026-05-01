locals {
  all_teams = merge(github_team.root, github_team.children)
}

output "team_ids" {
  value = {
    for k, v in local.all_teams :
    k => v.id
  }
}

output "team_names" {
  value = {
    for k, v in local.all_teams :
    k => v.name
  }
}

output "team_privacy" {
  value = {
    for k, v in local.all_teams :
    k => v.privacy
  }
}

output "team_parent_team_id" {
  value = {
    for k, v in local.all_teams :
    k => v.parent_team_id
  }
}

output "team_slugs" {
  value = {
    for k, v in local.all_teams :
    k => v.slug
  }
}
