terraform {
  required_version = ">= 1.11"

  required_providers {
    anthropic = {
      source  = "anthropics/anthropic"
      version = "0.1.0"
    }
  }
}

provider "anthropic" {
  organization_id = var.organization_id
}
