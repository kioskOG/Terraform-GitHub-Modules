output "ruleset_id" {
  value = github_repository_ruleset.branch_protection.id
}

output "mode" {
  value = var.protection_mode
}
