resource "azurerm_kubernetes_cluster" "this" {
  name                              = var.name
  location                          = var.location
  resource_group_name               = var.resource_group_name
  dns_prefix                        = var.dns_prefix
  kubernetes_version                = var.kubernetes_version
  node_resource_group               = var.node_resource_group_name
  sku_tier                          = var.sku_tier
  support_plan                      = var.support_plan
  automatic_upgrade_channel         = var.automatic_upgrade_channel
  node_os_upgrade_channel           = var.node_os_upgrade_channel
  role_based_access_control_enabled = true
  local_account_disabled            = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true
  run_command_enabled               = false
  tags                              = var.tags

  identity {
    type = "SystemAssigned"
  }

  node_provisioning_profile {
    mode = "Manual"
  }

  linux_profile {
    admin_username = var.admin_username

    ssh_key {
      key_data = var.ssh_public_key
    }
  }

  default_node_pool {
    name                         = var.default_node_pool.name
    vm_size                      = var.default_node_pool.vm_size
    temporary_name_for_rotation  = var.default_node_pool.temporary_name_for_rotation
    type                         = "VirtualMachineScaleSets"
    auto_scaling_enabled         = var.default_node_pool.auto_scaling_enabled
    node_count                   = var.default_node_pool.node_count
    min_count                    = var.default_node_pool.auto_scaling_enabled ? var.default_node_pool.min_count : null
    max_count                    = var.default_node_pool.auto_scaling_enabled ? var.default_node_pool.max_count : null
    vnet_subnet_id               = var.network_profile.subnet_id
    zones                        = var.default_node_pool.zones
    os_sku                       = var.default_node_pool.os_sku
    os_disk_size_gb              = var.default_node_pool.os_disk_size_gb
    os_disk_type                 = var.default_node_pool.os_disk_type
    max_pods                     = var.default_node_pool.max_pods
    only_critical_addons_enabled = var.default_node_pool.only_critical_addons_enabled
    scale_down_mode              = var.default_node_pool.scale_down_mode
    node_labels                  = merge({ "platform.azure/pool-role" = "system" }, var.default_node_pool.node_labels)

    upgrade_settings {
      max_surge                     = var.default_node_pool.upgrade_settings.max_surge
      drain_timeout_in_minutes      = try(var.default_node_pool.upgrade_settings.drain_timeout_in_minutes, null)
      node_soak_duration_in_minutes = try(var.default_node_pool.upgrade_settings.node_soak_duration_in_minutes, null)
    }
  }

  azure_active_directory_role_based_access_control {
    tenant_id              = var.tenant_id
    admin_group_object_ids = var.admin_group_object_ids
    azure_rbac_enabled     = true
  }

  api_server_access_profile {
    authorized_ip_ranges = toset(var.api_server_authorized_ip_ranges)
  }

  network_profile {
    network_plugin      = var.network_profile.network_plugin
    network_plugin_mode = var.network_profile.network_plugin_mode
    network_policy      = var.network_profile.network_policy
    network_data_plane  = var.network_profile.network_data_plane
    load_balancer_sku   = var.network_profile.load_balancer_sku
    outbound_type       = var.network_profile.outbound_type
    pod_cidr            = var.network_profile.pod_cidr
    service_cidr        = var.network_profile.service_cidr
    dns_service_ip      = var.network_profile.dns_service_ip

    dynamic "load_balancer_profile" {
      for_each = var.network_profile.load_balancer_profile == null ? [] : [var.network_profile.load_balancer_profile]

      content {
        outbound_ports_allocated = try(load_balancer_profile.value.outbound_ports_allocated, null)
        idle_timeout_in_minutes  = try(load_balancer_profile.value.idle_timeout_in_minutes, null)
      }
    }
  }

  key_vault_secrets_provider {
    secret_rotation_enabled  = var.key_vault_secrets_provider.secret_rotation_enabled
    secret_rotation_interval = var.key_vault_secrets_provider.secret_rotation_interval
  }

  dynamic "web_app_routing" {
    for_each = var.web_app_routing.enabled ? [var.web_app_routing] : []

    content {
      dns_zone_ids             = web_app_routing.value.dns_zone_ids
      default_nginx_controller = web_app_routing.value.default_nginx_controller
    }
  }

  storage_profile {
    blob_driver_enabled         = false
    disk_driver_enabled         = true
    file_driver_enabled         = true
    snapshot_controller_enabled = true
  }

  lifecycle {
    ignore_changes = [
      default_node_pool[0].node_count,
    ]
  }
}
