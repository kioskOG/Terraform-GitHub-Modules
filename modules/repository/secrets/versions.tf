terraform {
  required_version = ">= 1.12.2"
  backend "s3" {}
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "5.2.0"
    }
  }
}

provider "aws" {
  region = var.region
}

provider "aws" {
  alias  = "secrets"
  region = var.secret_region
}
