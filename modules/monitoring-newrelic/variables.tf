variable "identity_name" {
  description = "Managed identity name for the New Relic workload."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the managed identity."
  type        = string
}

variable "location" {
  description = "Azure region for the managed identity."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID for workload identity annotation output."
  type        = string
}

variable "aks_oidc_issuer_url" {
  description = "OIDC issuer URL exposed by the AKS cluster."
  type        = string
}

variable "service_account_namespace" {
  description = "Namespace used by the New Relic service account."
  type        = string
  default     = "newrelic"
}

variable "service_account_name" {
  description = "Service account name bound to the New Relic workload identity."
  type        = string
  default     = "newrelic-workload"
}

variable "key_vault_scope_id" {
  description = "Resource ID of the AKS-specific Key Vault used for New Relic bootstrap secrets."
  type        = string
}

variable "key_vault_secret_names" {
  description = "Expected New Relic secret names stored in the AKS-specific Key Vault."
  type = object({
    license_key = string
    account_id  = string
  })
}

variable "tags" {
  description = "Tags applied to the managed identity."
  type        = map(string)
  default     = {}
}
