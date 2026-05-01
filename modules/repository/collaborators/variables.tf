variable "repository" {
  type = string
}

variable "users" {
  description = "Map of username → permission"
  type        = map(string)
  default     = {}
}

variable "teams" {
  description = "Map of team_slug → permission"
  type        = map(string)
  default     = {}
}

variable "region" {
  description = "AWS region for default provider configuration"
  type        = string
}
