variable "repository" {
  type = string
}

variable "secrets" {
  description = "Map of GitHub secret name -> config (secret_arn and key)"
  type = map(object({
    secret_arn = string
    key        = string
  }))
  default = {}
}

variable "secret_region" {
  description = "AWS region for Secrets Manager"
  type        = string
}

variable "region" {
  description = "AWS region for default provider configuration"
  type        = string
}
