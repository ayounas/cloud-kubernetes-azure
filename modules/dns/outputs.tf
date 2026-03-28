output "public_zone_ids" {
  description = "All public zone IDs, both created and referenced."
  value       = local.public_zone_ids
}

output "private_zone_ids" {
  description = "All private zone IDs, both created and referenced."
  value       = local.private_zone_ids
}

output "created_public_zones" {
  description = "Created public Azure DNS zones keyed by zone name."
  value = {
    for name, zone in azurerm_dns_zone.public : name => {
      id                  = zone.id
      resource_group_name = zone.resource_group_name
      name_servers        = zone.name_servers
    }
  }
}

output "created_private_zones" {
  description = "Created private Azure DNS zones keyed by zone name."
  value = {
    for name, zone in azurerm_private_dns_zone.private : name => {
      id                  = zone.id
      resource_group_name = zone.resource_group_name
    }
  }
}
