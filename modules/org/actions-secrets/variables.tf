variable "org" {
  description = "GitHub organization name"
  type        = string
}

variable "secret_region" {
  type = string
}

variable "visibility" {
  description = "The visibility of the organization secret. Can be 'all', 'private', or 'selected'."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["all", "private", "selected"], var.visibility)
    error_message = "Visibility must be one of: all, private, selected."
  }
}

variable "selected_repositories" {
  description = "A list of repository names to share the secret with. Only used if visibility is 'selected'."
  type        = list(string)
  default     = []
}

variable "selected_repository_ids" {
  description = "A list of repository IDs to share the secret with. Only used if visibility is 'selected'."
  type        = list(number)
  default     = []
}

variable "secrets" {
  description = "Map of GitHub secret → AWS secret reference"
  type = map(object({
    secret_arn = string
    key        = string
  }))
}

variable "region" {
  description = "AWS region for provider configuration (required by the root Terragrunt config)"
  type        = string
}
