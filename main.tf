terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  wing_slug = replace(lower(var.wing_name), " ", "-")

  tags = {
    owner      = var.owner
    wing       = local.wing_slug
    cleaned_by = "sara"
  }
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_resource_group" "wing" {
  name     = "rg-${local.wing_slug}"
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "wing_storage" {
  name                     = "wing${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = local.tags

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "welcome" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.wing_storage.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"
  source_content         = <<-HTML
    <meta charset="utf-8">
    <h1>Welcome to ${var.wing_name}! 🦋</h1>
    <p>Owner: ${var.owner}</p>
    <p>Guests: ${join(", ", var.guests)}</p>
  HTML
}

