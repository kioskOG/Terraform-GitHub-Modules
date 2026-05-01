# live/orgs/pathly-org/teams/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../..//modules/org/teams"
}

inputs = {
  teams = {
    platform = {
      description = "Platform team"
    }

    data-engineering = {
      description = "Data team"
    }

    devops = {
      description = "DevOps team"
      parent      = "platform"
    }

    backend = {
      description = "Backend team"
      parent      = "platform"
    }

    qa = {
      description = "QA team"
      parent      = "platform"
    }
  }
}