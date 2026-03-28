resource "azurerm_key_vault" "this" {
  name                          = var.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  tenant_id                     = var.tenant_id
  sku_name                      = var.sku_name
  rbac_authorization_enabled    = true
  public_network_access_enabled = var.public_network_access_enabled
  purge_protection_enabled      = true
  soft_delete_retention_days    = var.soft_delete_retention_days
  tags                          = var.tags

  dynamic "network_acls" {
    for_each = var.network_acls == null ? [] : [var.network_acls]

    content {
      bypass                     = network_acls.value.bypass
      default_action             = network_acls.value.default_action
      ip_rules                   = network_acls.value.ip_rules
      virtual_network_subnet_ids = network_acls.value.virtual_network_subnet_ids
    }
  }
}

locals {
  expected_secret_uris = {
    for secret_name in var.expected_secret_names : secret_name => "${azurerm_key_vault.this.vault_uri}secrets/${secret_name}"
  }

  expected_certificate_uris = {
    for certificate_name in var.expected_certificate_names : certificate_name => "${azurerm_key_vault.this.vault_uri}certificates/${certificate_name}"
  }
}
