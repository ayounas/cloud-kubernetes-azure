module "naming" {
  source = "../../modules/naming"

  prefix           = var.name_prefix
  application_name = var.application_name
  environment      = var.mandatory_tags.environment
  region_short     = var.region_short
  instance         = var.instance
  unique_seed      = var.unique_seed
}

locals {
  tags = merge({
    businessunit = var.mandatory_tags.businessunit
    costcentre   = var.mandatory_tags.costcentre
    environment  = var.mandatory_tags.environment
  }, var.additional_tags)
}

resource "azurerm_resource_group" "this" {
  name     = coalesce(var.resource_group_name_override, module.naming.names.resource_group)
  location = var.location
  tags     = local.tags
}

module "acr" {
  source = "../../modules/acr"

  name                          = coalesce(var.acr_name_override, module.naming.names.container_registry)
  resource_group_name           = azurerm_resource_group.this.name
  location                      = azurerm_resource_group.this.location
  sku                           = var.sku
  public_network_access_enabled = var.public_network_access_enabled
  zone_redundancy_enabled       = var.zone_redundancy_enabled
  tags                          = local.tags
}
