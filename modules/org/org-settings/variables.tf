variable "name" {
  description = "GitHub organization name"
  type        = string
}

variable "billing_email" {
  type    = string
  default = null
}

variable "company" {
  type    = string
  default = null
}

variable "blog" {
  type    = string
  default = null
}

variable "location" {
  type    = string
  default = null
}

variable "default_repository_permission" {
  description = "read | write | admin | none"
  type        = string
  default     = "read"
}

variable "members_can_create_repositories" {
  type    = bool
  default = false
}

variable "members_can_create_private_repositories" {
  type    = bool
  default = false
}

variable "members_can_create_public_repositories" {
  type    = bool
  default = false
}

variable "members_can_create_pages" {
  type    = bool
  default = false
}

variable "members_can_fork_private_repositories" {
  type    = bool
  default = false
}

variable "region" {
  type        = string
  description = "AWS region for default provider configuration"
}

variable "members_can_create_internal_repositories" {
  type    = bool
  default = false
}

variable "members_can_create_public_pages" {
  type    = bool
  default = false
}

variable "members_can_create_private_pages" {
  type    = bool
  default = false
}

variable "web_commit_signoff_required" {
  type    = bool
  default = false
}

variable "advanced_security_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "dependabot_alerts_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "dependabot_security_updates_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "dependency_graph_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "secret_scanning_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "secret_scanning_push_protection_enabled_for_new_repositories" {
  type    = bool
  default = false
}

variable "email" {
  type    = string
  default = null
}

variable "description" {
  type    = string
  default = null
}

variable "has_organization_projects" {
  type    = bool
  default = false
}

variable "has_repository_projects" {
  type    = bool
  default = false
}

