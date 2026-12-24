terraform {
  required_version = ">= 1.16.2"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }
  }

  # Remote state stored in Azure Blob Storage (stdevopsinternal / tf-state / docs-streakjs/docs.tfstate).
  # Authentication is supplied via ARM_SAS_TOKEN (or Azure OIDC/SPN env vars).
  backend "azurerm" {
    storage_account_name = "stdevopsinternal"
    container_name       = "tf-state"
    key                  = "docs-streakjs/docs.tfstate"
  }
}

