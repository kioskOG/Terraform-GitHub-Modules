variable "team_members" {
  description = "A nested map where the first key is the team slug and the second key is the GitHub username. The value is the role (member or maintainer)."
  type        = map(map(string))
  default     = {}

  validation {
    condition = alltrue([
      for team, members in var.team_members : alltrue([
        for user, role in members : contains(["member", "maintainer"], role)
      ])
    ])
    error_message = "Role must be either 'member' or 'maintainer'."
  }
}

variable "team_ids" {
  description = "A map of team slugs to their respective GitHub team IDs."
  type        = map(string)
}

variable "region" {
  type        = string
  description = "AWS region for provider configuration (required by the root Terragrunt config)."
}
