variable "teams" {
  description = "Map of team definitions"
  type = map(object({
    description = optional(string, "")
    privacy     = optional(string, "closed") # closed | secret
    parent      = optional(string, null)     # parent team key
  }))
}

variable "region" {
  type        = string
  description = "AWS region for default provider configuration"
}
