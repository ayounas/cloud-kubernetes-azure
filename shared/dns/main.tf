module "naming" {
  source = "../../modules/naming"

  prefix           = var.name_prefix
  application_name = var.application_name
  environment      = var.mandatory_tags.environment
  region_short     = var.region_short
  instance         = var.instance
  unique_seed      = "shared-dns"
}

locals {
  tags = merge({
    businessunit = var.mandatory_tags.businessunit
    costcentre   = var.mandatory_tags.costcentre
    environment  = var.mandatory_tags.environment
  }, var.additional_tags)

  create_public_zones = {
    for zone_name in var.public_zone_names : zone_name => {
      resource_group_name = azurerm_resource_group.this.name
      tags                = {}
    }
  }

  create_private_zones = {
    for zone_name, zone in var.private_zones : zone_name => {
      resource_group_name   = azurerm_resource_group.this.name
      tags                  = {}
      virtual_network_links = try(zone.virtual_network_links, {})
    }
  }
}

resource "azurerm_resource_group" "this" {
  name     = module.naming.names.resource_group
  location = var.location
  tags     = local.tags
}

module "dns" {
  source = "../../modules/dns"

  create_public_zones  = local.create_public_zones
  create_private_zones = local.create_private_zones
  tags                 = local.tags
}
