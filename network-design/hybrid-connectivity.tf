# Hybrid Connectivity Blueprint (ExpressRoute + S2S VPN Failover)

resource "azurerm_virtual_network" "hub" {
  name                = "vnet-${var.org_prefix}-hub-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.landing_zone["connectivity"].name
  address_space       = ["10.100.0.0/16"]
  tags                = local.common_tags
}

resource "azurerm_subnet" "gateway_subnet" {
  name                 = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.landing_zone["connectivity"].name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.100.255.0/26"]
}

resource "azurerm_public_ip" "er_gw_pip" {
  name                = "pip-${var.org_prefix}-ergw-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.landing_zone["connectivity"].name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = ["1", "2", "3"]
  tags                = local.common_tags
}

resource "azurerm_virtual_network_gateway" "expressroute_gw" {
  name                = "ergw-${var.org_prefix}-hub-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.landing_zone["connectivity"].name
  type                = "ExpressRoute"
  sku                 = "ErGw2AZ"

  ip_configuration {
    name                          = "default"
    public_ip_address_id          = azurerm_public_ip.er_gw_pip.id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = azurerm_subnet.gateway_subnet.id
  }

  tags = local.common_tags
}
