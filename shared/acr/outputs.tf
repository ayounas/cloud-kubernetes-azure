output "resource_group_name" {
  description = "Shared ACR resource group."
  value       = azurerm_resource_group.this.name
}

output "acr_id" {
  description = "Shared ACR resource ID."
  value       = module.acr.id
}

output "acr_name" {
  description = "Shared ACR name."
  value       = module.acr.name
}

output "login_server" {
  description = "Shared ACR login server."
  value       = module.acr.login_server
}
