module "official" {
  source = "Azure/naming/azurerm"

  prefix                 = var.prefix == null ? [] : [var.prefix]
  suffix                 = compact([var.application_name, var.environment, var.region_short, var.instance])
  unique-length          = var.unique_length
  unique-seed            = var.unique_seed
  unique-include-numbers = true
}

locals {
  names = {
    resource_group          = module.official.resource_group.name
    aks_cluster             = module.official.kubernetes_cluster.name
    dns_prefix              = substr(module.official.kubernetes_cluster.name, 0, 54)
    node_resource_group     = substr("${module.official.resource_group.name}-nodes", 0, 90)
    user_assigned_identity  = module.official.user_assigned_identity.name
    log_analytics_workspace = module.official.log_analytics_workspace.name
    key_vault               = module.official.key_vault.name_unique
    container_registry      = module.official.container_registry.name_unique
    storage_account         = module.official.storage_account.name_unique
    storage_container       = module.official.storage_container.name
    route_table             = module.official.route_table.name
    subnet                  = module.official.subnet.name
  }
}
