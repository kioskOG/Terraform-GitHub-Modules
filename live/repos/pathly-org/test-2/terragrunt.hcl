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
    name        = "test-2"
    description = "Test repository"
    visibility  = "public"
  }
)
