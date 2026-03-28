output "resource_group_name" {
  description = "Environment resource group name."
  value       = azurerm_resource_group.foundation.name
}

output "aks_name" {
  description = "AKS cluster name."
  value       = module.aks.name
}

output "aks_id" {
  description = "AKS cluster resource ID."
  value       = module.aks.id
}

output "aks_fqdn" {
  description = "AKS API server FQDN."
  value       = module.aks.fqdn
}

output "oidc_issuer_url" {
  description = "OIDC issuer URL for the cluster."
  value       = module.aks.oidc_issuer_url
}

output "kube_config" {
  description = "Minimal kubeconfig values consumed by the cluster-addons root."
  value       = module.aks.kube_config
  sensitive   = true
}

output "aks_kubelet_identity" {
  description = "AKS kubelet managed identity."
  value       = module.aks.kubelet_identity
}

output "key_vault" {
  description = "AKS-specific Key Vault details."
  value = {
    id                        = module.key_vault.id
    name                      = module.key_vault.name
    vault_uri                 = module.key_vault.vault_uri
    expected_secret_uris      = module.key_vault.expected_secret_uris
    expected_certificate_uris = module.key_vault.expected_certificate_uris
  }
}

output "dns_zone_ids" {
  description = "All Azure DNS zone IDs attached to Application Routing."
  value = {
    public  = module.dns.public_zone_ids
    private = module.dns.private_zone_ids
  }
}

output "new_relic" {
  description = "Azure-side New Relic integration outputs."
  value = var.new_relic.enabled ? {
    managed_identity_client_id  = module.new_relic[0].managed_identity_client_id
    service_account_namespace   = module.new_relic[0].service_account_namespace
    service_account_name        = module.new_relic[0].service_account_name
    service_account_annotations = module.new_relic[0].service_account_annotations
    key_vault_secret_names      = module.new_relic[0].key_vault_secret_names
  } : null
}

output "role_assignment_catalog" {
  description = "Explicit RBAC grants applied by the foundation root."
  value = merge(
    module.role_assignments.catalog,
    var.new_relic.enabled ? module.new_relic[0].role_assignment_catalog : {},
  )
}
