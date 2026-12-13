terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy = false
    }
  }
}

locals {
  common_tags = merge(var.tags, {
    Framework = "CAF-Enterprise-Migration"
    ManagedBy = "Terraform"
  })
}

resource "azurerm_resource_group" "landing_zone" {
  for_each = toset(var.landing_zone_rgs)

  name     = "rg-${var.org_prefix}-${each.value}-${var.environment}"
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_log_analytics_workspace" "central_logging" {
  name                = "law-${var.org_prefix}-mig-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.landing_zone["management"].name
  sku                 = "PerGB2018"
  retention_in_days   = 90
  tags                = local.common_tags
}

resource "azurerm_recovery_services_vault" "migration_vault" {
  name                = "rsv-${var.org_prefix}-mig-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.landing_zone["migration"].name
  sku                 = "Standard"
  soft_delete_enabled = true
  tags                = local.common_tags
}
