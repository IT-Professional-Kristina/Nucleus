terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# NUCLEUS - Resource Group
# The container for all NUCLEUS energy infrastructure
resource "azurerm_resource_group" "nucleus" {
  name     = "nucleus-rg"
  location = "East US"
}

# NUCLEUS - Virtual Network
# The private network connecting all energy services
resource "azurerm_virtual_network" "nucleus" {
  name                = "nucleus-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.nucleus.location
  resource_group_name = azurerm_resource_group.nucleus.name
}

# NUCLEUS - Container Registry
# Stores containerized energy microservices
resource "azurerm_container_registry" "nucleus" {
  name                = "nucleusac1"
  resource_group_name = azurerm_resource_group.nucleus.name
  location            = azurerm_resource_group.nucleus.location
  sku                 = "Basic"
}

# NUCLEUS - Service Bus
# Message pipeline carrying energy readings between services
resource "azurerm_servicebus_namespace" "nucleus" {
  name                = "nucleus-bus"
  location            = "West US"
  resource_group_name = azurerm_resource_group.nucleus.name
  sku                 = "Basic"
}

# NUCLEUS - Log Analytics Workspace
# Monitors health and performance of all energy services
resource "azurerm_log_analytics_workspace" "nucleus" {
  name                = "nucleus-monitor"
  location            = azurerm_resource_group.nucleus.location
  resource_group_name = azurerm_resource_group.nucleus.name
  sku                 = "PerGB2018"
}