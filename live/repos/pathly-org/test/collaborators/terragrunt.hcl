# live/repos/pathly-org/test/collaborators/terragrunt.hcl

include {
  path = find_in_parent_folders("../../terragrunt.hcl")
}

terraform {
  source = "../../../../..//modules/repository/collaborators"
}

inputs = {
  repository = "test"

  users = {
    "kioskOG"   = "admin"
    # "alice"   = "push"
    # "bob"     = "pull"
  }

  teams = {
    # "devops"  = "admin"
    # "backend" = "push"
    # "qa"      = "pull"
  }
}
