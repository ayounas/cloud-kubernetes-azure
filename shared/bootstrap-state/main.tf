module "naming" {
  source = "../../modules/naming"

  prefix           = var.name_prefix
  application_name = var.application_name
  environment      = var.mandatory_tags.environment
  region_short     = var.region_short
  instance         = var.instance
  unique_seed      = var.unique_seed
}

locals {
  tags = merge({
    businessunit = var.mandatory_tags.businessunit
    costcentre   = var.mandatory_tags.costcentre
    environment  = var.mandatory_tags.environment
  }, var.additional_tags)
}

resource "azurerm_resource_group" "this" {
  name     = module.naming.names.resource_group
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "this" {
  name                              = module.naming.names.storage_account
  resource_group_name               = azurerm_resource_group.this.name
  location                          = azurerm_resource_group.this.location
  account_tier                      = "Standard"
  account_replication_type          = "GRS"
  account_kind                      = "StorageV2"
  min_tls_version                   = "TLS1_2"
  https_traffic_only_enabled        = true
  public_network_access_enabled     = true
  shared_access_key_enabled         = false
  allow_nested_items_to_be_public   = false
  infrastructure_encryption_enabled = true
  tags                              = local.tags

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }
}

resource "azurerm_storage_container" "this" {
  name                  = var.state_container_name
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"
}

# Principal: each explicitly listed automation or operator identity.
# Role: Storage Blob Data Contributor.
# Scope: backend storage account only.
# Why: allows state read and write without falling back to shared keys.
module "role_assignments" {
  source = "../../modules/role-assignments"

  assignments = {
    for name, assignment in var.state_data_contributors : name => {
      principal_id          = assignment.principal_id
      principal_description = assignment.principal_description
      role_definition_name  = "Storage Blob Data Contributor"
      scope                 = azurerm_storage_account.this.id
      rationale             = "Allows Terraform state operations against the Azure Storage backend without enabling shared access keys."
    }
  }
}
