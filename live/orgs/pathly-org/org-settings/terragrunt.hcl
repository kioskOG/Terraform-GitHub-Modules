# live/orgs/pathly-org/org-settings/terragrunt.hcl

include {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../..//modules/org/org-settings"
}

inputs = {
    name  = "RG28bU"
    advanced_security_enabled_for_new_repositories               = false
    billing_email                                                = "abc@example.com"
    default_repository_permission                                = "read"
    dependabot_alerts_enabled_for_new_repositories               = false
    dependabot_security_updates_enabled_for_new_repositories     = false
    dependency_graph_enabled_for_new_repositories                = false
    has_organization_projects                                    = true
    has_repository_projects                                      = true
    members_can_create_internal_repositories                     = false
    members_can_create_pages                                     = true
    members_can_create_private_pages                             = true
    members_can_create_private_repositories                      = true
    members_can_create_public_pages                              = true
    members_can_create_public_repositories                       = true
    members_can_create_repositories                              = true
    members_can_fork_private_repositories                        = false
    secret_scanning_enabled_for_new_repositories                 = false
    secret_scanning_push_protection_enabled_for_new_repositories = false
    web_commit_signoff_required                                  = false
}


# Import Exisitng Org Settings to Terraform State
# terragrunt state list
# terragrunt import github_organization_settings.this pathly-org
# terragrunt state show github_organization_settings.this