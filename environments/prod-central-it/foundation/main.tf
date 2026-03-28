data "azurerm_client_config" "current" {}

module "naming" {
  source = "../../../modules/naming"

  prefix           = var.name_prefix
  application_name = local.workload_name
  environment      = local.environment_code
  region_short     = var.region_short
  instance         = var.instance
  unique_seed      = var.unique_seed
}

resource "azurerm_resource_group" "foundation" {
  name     = module.naming.names.resource_group
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "../../../modules/network-integration"

  create_subnet                  = var.create_aks_subnet
  existing_subnet_id             = var.existing_aks_subnet_id
  resource_group_name            = var.aks_vnet_resource_group_name
  virtual_network_name           = var.aks_vnet_name
  subnet_name                    = coalesce(var.aks_subnet_name, module.naming.names.subnet)
  subnet_address_prefixes        = var.aks_subnet_address_prefixes
  service_endpoints              = var.aks_subnet_service_endpoints
  route_table_id                 = var.aks_route_table_id
  network_security_group_id      = var.aks_network_security_group_id
  dns_servers                    = var.enterprise_dns_servers
  outbound_firewall_ip_addresses = var.outbound_firewall_ip_addresses
  vwan_reference                 = local.vwan_reference
}

module "dns" {
  source = "../../../modules/dns"

  create_public_zones       = var.create_public_dns_zones
  create_private_zones      = var.create_private_dns_zones
  existing_public_zone_ids  = var.existing_public_dns_zone_ids
  existing_private_zone_ids = var.existing_private_dns_zone_ids
  tags                      = local.tags
}

module "key_vault" {
  source = "../../../modules/key-vault-integration"

  name                          = coalesce(var.key_vault_name_override, module.naming.names.key_vault)
  resource_group_name           = azurerm_resource_group.foundation.name
  location                      = azurerm_resource_group.foundation.location
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  public_network_access_enabled = var.key_vault_public_network_access_enabled
  expected_secret_names         = local.expected_key_vault_secret_names
  expected_certificate_names    = var.expected_certificate_names
  network_acls                  = local.key_vault_network_acls
  tags                          = local.tags
}

module "aks" {
  source = "../../../modules/aks-cluster"

  name                            = module.naming.names.aks_cluster
  resource_group_name             = azurerm_resource_group.foundation.name
  location                        = azurerm_resource_group.foundation.location
  dns_prefix                      = module.naming.names.dns_prefix
  node_resource_group_name        = module.naming.names.node_resource_group
  kubernetes_version              = var.kubernetes_version
  support_plan                    = var.support_plan
  ssh_public_key                  = var.ssh_public_key
  tenant_id                       = var.tenant_id
  admin_group_object_ids          = var.aks_admin_group_object_ids
  api_server_authorized_ip_ranges = var.api_server_authorized_ip_ranges
  network_profile = {
    subnet_id      = module.network.subnet_id
    pod_cidr       = var.aks_network_profile.pod_cidr
    service_cidr   = var.aks_network_profile.service_cidr
    dns_service_ip = var.aks_network_profile.dns_service_ip
    outbound_type  = var.aks_network_profile.outbound_type
  }
  default_node_pool = var.system_node_pool
  key_vault_secrets_provider = {
    secret_rotation_enabled  = true
    secret_rotation_interval = "2m"
  }
  web_app_routing = {
    enabled                  = var.application_routing_enabled
    dns_zone_ids             = local.application_routing_dns_zone_ids
    default_nginx_controller = var.application_routing_default_controller
  }
  tags = local.tags
}

module "user_pool" {
  count  = var.user_node_pool.enabled ? 1 : 0
  source = "../../../modules/aks-nodepool"

  name                        = var.user_node_pool.name
  kubernetes_cluster_id       = module.aks.id
  vm_size                     = var.user_node_pool.vm_size
  auto_scaling_enabled        = var.user_node_pool.auto_scaling_enabled
  node_count                  = var.user_node_pool.node_count
  min_count                   = var.user_node_pool.min_count
  max_count                   = var.user_node_pool.max_count
  vnet_subnet_id              = module.network.subnet_id
  zones                       = var.user_node_pool.zones
  os_sku                      = var.user_node_pool.os_sku
  os_disk_size_gb             = var.user_node_pool.os_disk_size_gb
  os_disk_type                = var.user_node_pool.os_disk_type
  max_pods                    = var.user_node_pool.max_pods
  scale_down_mode             = var.user_node_pool.scale_down_mode
  node_labels                 = var.user_node_pool.node_labels
  node_taints                 = var.user_node_pool.node_taints
  temporary_name_for_rotation = var.user_node_pool.temporary_name_for_rotation
  upgrade_settings            = var.user_node_pool.upgrade_settings
  tags                        = local.tags
}

module "new_relic" {
  count  = var.new_relic.enabled ? 1 : 0
  source = "../../../modules/monitoring-newrelic"

  identity_name             = coalesce(try(var.new_relic.identity_name_override, null), "${module.naming.names.user_assigned_identity}-nr")
  resource_group_name       = azurerm_resource_group.foundation.name
  location                  = azurerm_resource_group.foundation.location
  tenant_id                 = var.tenant_id
  aks_oidc_issuer_url       = module.aks.oidc_issuer_url
  service_account_namespace = var.new_relic.service_account_namespace
  service_account_name      = var.new_relic.service_account_name
  key_vault_scope_id        = module.key_vault.id
  key_vault_secret_names    = var.new_relic.key_vault_secret_names
  tags                      = local.tags
}

# Principal: the AKS kubelet managed identity.
# Role: AcrPull.
# Scope: the shared ACR only.
# Why: allows the cluster to pull images from the approved shared registry without broader registry rights.
#
# Principal: the AKS Application Routing managed identity.
# Role: DNS Zone Contributor or Private DNS Zone Contributor.
# Scope: each Azure DNS zone attached to the cluster.
# Why: allows the managed ingress add-on to create and manage ingress DNS records only on the supplied zones.
#
# Principal: the AKS Application Routing managed identity.
# Role: Key Vault Certificate User.
# Scope: the AKS-specific Key Vault only.
# Why: allows Application Routing to read ingress certificates from the dedicated cluster vault without broader secret permissions.
module "role_assignments" {
  source = "../../../modules/role-assignments"

  assignments = merge(
    {
      kubelet_acr_pull = {
        principal_id          = module.aks.kubelet_identity.object_id
        principal_description = "AKS kubelet identity for ${module.aks.name}"
        role_definition_name  = "AcrPull"
        scope                 = var.shared_acr_id
        rationale             = "Allows the kubelet identity to pull images from the shared ACR used by the platform."
      }
    },
    var.application_routing_enabled ? {
      app_routing_key_vault_certificate_user = {
        principal_id          = module.aks.web_app_routing_identity.object_id
        principal_description = "AKS Application Routing identity for ${module.aks.name}"
        role_definition_name  = "Key Vault Certificate User"
        scope                 = module.key_vault.id
        rationale             = "Allows the native AKS ingress add-on to read certificates from the cluster-specific Key Vault."
      }
    } : {},
    var.application_routing_enabled ? {
      for index, zone_id in module.dns.public_zone_ids : "app_routing_public_dns_${index}" => {
        principal_id          = module.aks.web_app_routing_identity.object_id
        principal_description = "AKS Application Routing identity for ${module.aks.name}"
        role_definition_name  = "DNS Zone Contributor"
        scope                 = zone_id
        rationale             = "Allows the native AKS ingress add-on to manage public ingress records in the attached Azure DNS zone."
      }
    } : {},
    var.application_routing_enabled ? {
      for index, zone_id in module.dns.private_zone_ids : "app_routing_private_dns_${index}" => {
        principal_id          = module.aks.web_app_routing_identity.object_id
        principal_description = "AKS Application Routing identity for ${module.aks.name}"
        role_definition_name  = "Private DNS Zone Contributor"
        scope                 = zone_id
        rationale             = "Allows the native AKS ingress add-on to manage private ingress records in the attached Azure Private DNS zone."
      }
    } : {},
  )
}
