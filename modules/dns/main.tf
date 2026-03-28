resource "azurerm_dns_zone" "public" {
  for_each = var.create_public_zones

  name                = each.key
  resource_group_name = each.value.resource_group_name
  tags                = merge(var.tags, try(each.value.tags, {}))
}

resource "azurerm_private_dns_zone" "private" {
  for_each = var.create_private_zones

  name                = each.key
  resource_group_name = each.value.resource_group_name
  tags                = merge(var.tags, try(each.value.tags, {}))
}

locals {
  private_zone_links = merge([
    for zone_name, zone in var.create_private_zones : {
      for link_name, link in try(zone.virtual_network_links, {}) : "${zone_name}/${link_name}" => {
        private_zone_name    = zone_name
        name                 = link_name
        virtual_network_id   = link.virtual_network_id
        registration_enabled = link.registration_enabled
        tags                 = try(link.tags, {})
        resource_group_name  = zone.resource_group_name
      }
    }
  ]...)
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each = local.private_zone_links

  name                  = each.value.name
  private_dns_zone_name = each.value.private_zone_name
  resource_group_name   = each.value.resource_group_name
  virtual_network_id    = each.value.virtual_network_id
  registration_enabled  = each.value.registration_enabled
  tags                  = merge(var.tags, each.value.tags)
}

locals {
  public_zone_ids = concat(
    [for zone in azurerm_dns_zone.public : zone.id],
    var.existing_public_zone_ids,
  )

  private_zone_ids = concat(
    [for zone in azurerm_private_dns_zone.private : zone.id],
    var.existing_private_zone_ids,
  )
}
