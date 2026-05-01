# live/repos/pathly-org/test/terragrunt.hcl

include "root" {
  path   = find_in_parent_folders()
  expose = true
}

terraform {
  source = "../../../..//modules/repository/core"
}

inputs = merge(
  include.root.inputs,
  {
    name        = "test"
    description = "Test repository"
    # Overriding visibility from repo.hcl if needed, otherwise it's inherited
    visibility  = "private"
    topics      = ["test", "platform"]
  }
)
