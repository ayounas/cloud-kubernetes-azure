output "managed_identity_id" {
  description = "Managed identity resource ID for the New Relic workload."
  value       = module.identity.id
}

output "managed_identity_name" {
  description = "Managed identity name for the New Relic workload."
  value       = module.identity.name
}

output "managed_identity_client_id" {
  description = "Managed identity client ID for the New Relic workload."
  value       = module.identity.client_id
}

output "managed_identity_principal_id" {
  description = "Managed identity principal ID for the New Relic workload."
  value       = module.identity.principal_id
}

output "service_account_namespace" {
  description = "Namespace that should host the New Relic service account."
  value       = var.service_account_namespace
}

output "service_account_name" {
  description = "Service account name bound to the workload identity."
  value       = var.service_account_name
}

output "service_account_annotations" {
  description = "Annotations required to bind the Kubernetes service account to the Azure workload identity."
  value       = local.service_account_annotations
}

output "key_vault_secret_names" {
  description = "Expected New Relic secret names that must exist in the AKS-specific Key Vault."
  value       = var.key_vault_secret_names
}

output "role_assignment_catalog" {
  description = "Permission catalog for the Azure-side New Relic integration."
  value       = module.role_assignments.catalog
}
