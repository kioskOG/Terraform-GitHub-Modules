variable "name" {
  description = "Repository name"
  type        = string
}

variable "description" {
  description = "Repository description"
  type        = string
  default     = ""
}

variable "visibility" {
  description = "public | private | internal"
  type        = string
  default     = "private"
}

variable "owner" {
  description = "GitHub org or user"
  type        = string
}

variable "topics" {
  description = "Repository topics"
  type        = list(string)
  default     = []
}

variable "has_issues" {
  type    = bool
  default = true
}

variable "has_projects" {
  type    = bool
  default = false
}

variable "has_wiki" {
  type    = bool
  default = false
}

variable "allow_merge_commit" {
  type    = bool
  default = false
}

variable "allow_squash_merge" {
  type    = bool
  default = true
}

variable "allow_rebase_merge" {
  type    = bool
  default = false
}

variable "delete_branch_on_merge" {
  type    = bool
  default = true
}

variable "auto_init" {
  type    = bool
  default = true
}

variable "default_branch" {
  description = "Default branch name"
  type        = string
  default     = "main"
}

variable "archived" {
  type    = bool
  default = false
}

variable "template" {
  description = "Template repo config"
  type = object({
    owner      = string
    repository = string
  })
  default = null
}

variable "region" {
  type        = string
  description = "AWS region"
}
