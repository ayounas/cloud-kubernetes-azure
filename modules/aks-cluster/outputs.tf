output "id" {
  description = "AKS cluster resource ID."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "AKS cluster name."
  value       = azurerm_kubernetes_cluster.this.name
}

output "resource_group_name" {
  description = "AKS control plane resource group name."
  value       = azurerm_kubernetes_cluster.this.resource_group_name
}

output "fqdn" {
  description = "AKS API server FQDN."
  value       = azurerm_kubernetes_cluster.this.fqdn
}

output "node_resource_group" {
  description = "Node resource group name."
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}

output "control_plane_principal_id" {
  description = "System-assigned managed identity principal ID used by the AKS control plane."
  value       = azurerm_kubernetes_cluster.this.identity[0].principal_id
}

output "kubelet_identity" {
  description = "Kubelet managed identity exported by AKS."
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0]
}

output "oidc_issuer_url" {
  description = "OIDC issuer URL used for Microsoft Entra Workload Identity."
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}

output "web_app_routing_identity" {
  description = "Managed identity used by the AKS Application Routing add-on when enabled."
  value       = try(azurerm_kubernetes_cluster.this.web_app_routing[0].web_app_routing_identity[0], null)
}

output "key_vault_secrets_provider_identity" {
  description = "Managed identity used by the AKS Key Vault Secrets Provider add-on."
  value       = azurerm_kubernetes_cluster.this.key_vault_secrets_provider[0].secret_identity[0]
}

output "kube_config" {
  description = "Minimal kubeconfig values required by the cluster-addons roots."
  sensitive   = true
  value = {
    host                   = azurerm_kubernetes_cluster.this.kube_config[0].host
    cluster_ca_certificate = azurerm_kubernetes_cluster.this.kube_config[0].cluster_ca_certificate
  }
}
