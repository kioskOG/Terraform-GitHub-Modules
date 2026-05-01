variable "repository" {
  description = "Repository name"
  type        = string
}

variable "owner" {
  description = "GitHub org or user"
  type        = string
}

variable "target" {
  description = "branch or tag"
  type        = string
  default     = "branch"
}

variable "enforcement" {
  description = "active or evaluate"
  type        = string
  default     = "active"
}

variable "pattern" {
  description = "Branch name pattern"
  type        = string
  default     = "main"
}

variable "required_approving_review_count" {
  type    = number
  default = 1
}

variable "require_code_owner_reviews" {
  type    = bool
  default = true
}

variable "required_status_checks" {
  type    = list(string)
  default = []
}

variable "allow_force_pushes" {
  type    = bool
  default = false
}

variable "allow_deletions" {
  type    = bool
  default = false
}

variable "require_signed_commits" {
  type    = bool
  default = false
}

variable "region" {
  description = "AWS region for provider configuration"
  type        = string
}




variable "protection_mode" {
  type        = string
  default     = "legacy" # default safe option
  description = "legacy | ruleset"
}

variable "ruleset_name" {
  type    = string
  default = "branch-protection"
}

