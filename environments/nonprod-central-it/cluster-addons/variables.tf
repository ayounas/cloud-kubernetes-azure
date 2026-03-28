variable "subscription_id" {
  description = "Subscription ID for the non-production central IT cluster."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID used for cluster access."
  type        = string
}

variable "foundation_state_resource_group_name" {
  description = "Resource group of the remote state storage account that holds foundation state."
  type        = string
}

variable "foundation_state_storage_account_name" {
  description = "Storage account used by the foundation remote state."
  type        = string
}

variable "foundation_state_container_name" {
  description = "Blob container used by the foundation remote state."
  type        = string
  default     = "tfstate"
}

variable "foundation_state_key" {
  description = "Blob key of the foundation remote state."
  type        = string
  default     = "environments/nonprod-central-it/foundation/terraform.tfstate"
}

variable "aks_aad_server_app_id" {
  description = "AKS Microsoft Entra server application ID used by kubelogin."
  type        = string
  default     = "6dae42f8-4368-4678-94ff-3960e28e3630"
}

variable "enable_new_relic" {
  description = "Whether to manage the in-cluster New Relic deployment."
  type        = bool
  default     = true
}

variable "new_relic_namespace_labels" {
  description = "Additional labels applied to the New Relic namespace."
  type        = map(string)
  default     = {}
}

variable "new_relic_release_name" {
  description = "Helm release name for nri-bundle."
  type        = string
  default     = "nri-bundle"
}

variable "new_relic_chart_version" {
  description = "Reserved for future use. The repository intentionally uses the latest chart version and does not pin it."
  type        = string
  default     = null
}

variable "new_relic_kubernetes_secret_name" {
  description = "Kubernetes secret name populated from Key Vault for the New Relic chart."
  type        = string
  default     = "newrelic-license"
}

variable "new_relic_kubernetes_secret_license_key_field" {
  description = "Key inside the synced Kubernetes secret that stores the New Relic license key."
  type        = string
  default     = "licenseKey"
}

variable "new_relic_kubernetes_secret_account_id_field" {
  description = "Key inside the synced Kubernetes secret that stores the New Relic account ID placeholder for future use."
  type        = string
  default     = "accountId"
}

variable "new_relic_secret_sync_bootstrap_image" {
  description = "ACR-hosted image used by the bootstrap job that mounts the SecretProviderClass and triggers Kubernetes secret sync before Helm deploys New Relic."
  type        = string
}

variable "new_relic_secret_sync_bootstrap_image_pull_policy" {
  description = "Image pull policy for the New Relic secret sync bootstrap job."
  type        = string
  default     = "IfNotPresent"
}

variable "enable_platform_storage_classes" {
  description = "Whether to create opinionated platform storage classes and snapshot classes."
  type        = bool
  default     = true
}
