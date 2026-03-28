resource "azurerm_kubernetes_cluster_node_pool" "this" {
  name                        = var.name
  kubernetes_cluster_id       = var.kubernetes_cluster_id
  vm_size                     = var.vm_size
  mode                        = var.mode
  auto_scaling_enabled        = var.auto_scaling_enabled
  node_count                  = var.node_count
  min_count                   = var.auto_scaling_enabled ? var.min_count : null
  max_count                   = var.auto_scaling_enabled ? var.max_count : null
  vnet_subnet_id              = var.vnet_subnet_id
  zones                       = var.zones
  os_sku                      = var.os_sku
  os_disk_size_gb             = var.os_disk_size_gb
  os_disk_type                = var.os_disk_type
  max_pods                    = var.max_pods
  scale_down_mode             = var.scale_down_mode
  node_labels                 = merge({ "platform.azure/pool-role" = lower(var.mode) }, var.node_labels)
  node_taints                 = var.node_taints
  temporary_name_for_rotation = var.temporary_name_for_rotation
  orchestrator_version        = var.orchestrator_version
  tags                        = var.tags

  upgrade_settings {
    max_surge                     = var.upgrade_settings.max_surge
    drain_timeout_in_minutes      = try(var.upgrade_settings.drain_timeout_in_minutes, null)
    node_soak_duration_in_minutes = try(var.upgrade_settings.node_soak_duration_in_minutes, null)
    max_unavailable               = try(var.upgrade_settings.max_unavailable, null)
  }

  lifecycle {
    ignore_changes = [
      node_count,
    ]
  }
}
