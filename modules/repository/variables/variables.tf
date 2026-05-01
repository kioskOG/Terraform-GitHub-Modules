variable "repository" {
  description = "Repository name"
  type        = string
}

variable "variables" {
  description = "Map of GitHub Actions variables"
  type        = map(string)
  default     = {}
}

variable "region" {
  description = "AWS region for default provider configuration"
  type        = string
}
