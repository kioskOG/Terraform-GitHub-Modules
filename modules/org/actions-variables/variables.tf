variable "org" {
  description = "GitHub organization name"
  type        = string
}

variable "visibility" {
  description = "The visibility of the organization variable. Can be 'all', 'private', or 'selected'."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["all", "private", "selected"], var.visibility)
    error_message = "Visibility must be one of: all, private, selected."
  }
}

variable "selected_repositories" {
  description = "A list of repository names to share the variable with. Only used if visibility is 'selected'."
  type        = list(string)
  default     = []
}

variable "selected_repository_ids" {
  description = "A list of repository IDs to share the variable with. Only used if visibility is 'selected'."
  type        = list(number)
  default     = []
}

variable "variables" {
  description = "Map of GitHub variable names to their values."
  type        = map(string)
}

variable "region" {
  description = "AWS region for Secrets Manager"
  type        = string
}
