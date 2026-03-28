output "resource_group_name" {
  description = "Backend resource group name."
  value       = azurerm_resource_group.this.name
}

output "storage_account_name" {
  description = "Backend storage account name."
  value       = azurerm_storage_account.this.name
}

output "container_name" {
  description = "Terraform state blob container name."
  value       = azurerm_storage_container.this.name
}

output "storage_account_id" {
  description = "Backend storage account resource ID."
  value       = azurerm_storage_account.this.id
}

output "role_assignment_catalog" {
  description = "Explicit RBAC grants applied by the backend bootstrap root."
  value       = module.role_assignments.catalog
}
