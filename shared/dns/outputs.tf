output "resource_group_name" {
  description = "Shared DNS resource group name."
  value       = azurerm_resource_group.this.name
}

output "public_zone_ids" {
  description = "Public DNS zone IDs created by this root."
  value       = module.dns.public_zone_ids
}

output "private_zone_ids" {
  description = "Private DNS zone IDs created by this root."
  value       = module.dns.private_zone_ids
}
