output "id" {
  description = "Node pool resource ID."
  value       = azurerm_kubernetes_cluster_node_pool.this.id
}

output "name" {
  description = "Node pool name."
  value       = azurerm_kubernetes_cluster_node_pool.this.name
}
