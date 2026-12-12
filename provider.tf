terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    http = {
      source  = "hashicorp/http"
      version = "~> 3.4"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    use_oidc = true
  }
}

provider "azurerm" {
  subscription_id = "e2ce07b9-11b4-4c6f-a2ec-9e1511fb7ea5"
  features {}
  use_oidc = true
}

provider "azuread" {
  use_oidc = true
}
