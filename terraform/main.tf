terraform {
  required_version = ">= 1.7.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  # Remote state stored in Azure Blob Storage
  # Uncomment and fill in once you create the storage account
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "stpetprojecttfstate"
  #   container_name       = "tfstate"
  #   key                  = "prod.terraform.tfstate"
  # }
}

provider "azurerm" {
  features {}
}

# ─────────────────────────
# Resource Group
# ─────────────────────────
resource "azurerm_resource_group" "main" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location

  tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}

# ─────────────────────────
# Container Instance (ACI)
# ─────────────────────────
resource "azurerm_container_group" "app" {
  name                = "aci-${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  os_type             = "Linux"
  ip_address_type     = "Public"
  dns_name_label      = "${var.project_name}-${var.environment}"

  # App container
  container {
    name   = "app"
    image  = "ghcr.io/${var.github_owner}/${var.image_name}:${var.image_tag}"
    cpu    = "0.5"
    memory = "0.5"

    ports {
      port     = 5000
      protocol = "TCP"
    }

    environment_variables = {
      FLASK_ENV = var.environment
    }
  }

  tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  }
}
