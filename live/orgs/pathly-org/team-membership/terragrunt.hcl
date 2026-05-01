# live/orgs/pathly-org/team-membership/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

dependency "teams" {
  config_path = "../teams"
}

terraform {
  source = "../../../..//modules/org/team-membership"
}

inputs = {
  team_ids = dependency.teams.outputs.team_ids

  team_members = {
    platform = {
      kioskOG = "maintainer"
      #alice = "member"
    }

    devops = {
      #bob   = "member"
      kioskOG = "maintainer"
    }

    qa = {
      kioskOG = "member"
    }
  }
}