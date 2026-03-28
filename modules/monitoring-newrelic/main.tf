module "identity" {
  source = "../managed-identity"

  name                = var.identity_name
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags

  federated_credentials = {
    workload = {
      audiences = ["api://AzureADTokenExchange"]
      issuer    = var.aks_oidc_issuer_url
      subject   = "system:serviceaccount:${var.service_account_namespace}:${var.service_account_name}"
    }
  }
}

# Principal: the New Relic workload identity created above.
# Role: Key Vault Secrets User.
# Scope: the AKS-specific Key Vault only.
# Why: allows the New Relic bootstrap service account to read the cluster-local New Relic secrets from the dedicated platform vault without introducing static credentials.
module "role_assignments" {
  source = "../role-assignments"

  assignments = {
    key_vault_secrets = {
      principal_id          = module.identity.principal_id
      principal_description = "New Relic workload identity ${module.identity.name}"
      role_definition_name  = "Key Vault Secrets User"
      scope                 = var.key_vault_scope_id
      rationale             = "Allows the New Relic bootstrap service account to read cluster-local observability secrets from the dedicated AKS Key Vault."
    }
  }
}

locals {
  service_account_annotations = {
    "azure.workload.identity/client-id" = module.identity.client_id
    "azure.workload.identity/tenant-id" = var.tenant_id
  }
}
