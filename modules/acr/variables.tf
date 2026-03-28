variable "name" {
  description = "Azure Container Registry name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the registry."
  type        = string
}

variable "location" {
  description = "Azure region for the registry."
  type        = string
}

variable "sku" {
  description = "Registry SKU. Premium is the default for production-ready networking and resilience options."
  type        = string
  default     = "Premium"
}

variable "public_network_access_enabled" {
  description = "Whether the registry keeps its public endpoint enabled."
  type        = bool
  default     = true
}

variable "zone_redundancy_enabled" {
  description = "Whether zone redundancy is enabled where supported."
  type        = bool
  default     = true
}

variable "quarantine_policy_enabled" {
  description = "Whether the registry quarantine policy is enabled. Premium-only."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the registry."
  type        = map(string)
  default     = {}
}
