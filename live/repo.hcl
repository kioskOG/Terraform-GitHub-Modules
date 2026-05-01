# live/_envcommon/repo.hcl

locals {
  repo_defaults = {
    visibility = "private"

    has_issues   = true
    has_projects = false
    has_wiki     = false

    allow_merge_commit = false
    allow_squash_merge = true
    allow_rebase_merge = false

    delete_branch_on_merge = true

    auto_init = true

    default_branch = "main"

    topics = [
      "managed-by-terraform"
    ]
  }
}