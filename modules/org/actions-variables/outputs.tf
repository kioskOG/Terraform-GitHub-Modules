output "variable_names" {
  description = "List of variable names created."
  value       = keys(github_actions_organization_variable.this)
}

output "variable_ids" {
  description = "Map of variable names to their GitHub IDs."
  value       = { for k, v in github_actions_organization_variable.this : k => v.id }
}
