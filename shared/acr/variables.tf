variable "subscription_id" {
  description = "Shared IT services subscription for the shared ACR."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID used by the shared ACR root."
  type        = string
}

variable "location" {
  description = "Azure region for the shared ACR."
  type        = string
  default     = "uksouth"
}

variable "name_prefix" {
  description = "Short naming prefix passed to the naming wrapper."
  type        = string
  default     = "plat"
}

variable "application_name" {
  description = "Application or platform code used for naming."
  type        = string
  default     = "acr"
}

variable "region_short" {
  description = "Short region code."
  type        = string
  default     = "uks"
}

variable "instance" {
  description = "Instance suffix for naming."
  type        = string
  default     = "01"
}

variable "unique_seed" {
  description = "Stable uniqueness seed used by the naming wrapper."
  type        = string
}

variable "resource_group_name_override" {
  description = "Optional explicit resource group name."
  type        = string
  default     = null
}

variable "acr_name_override" {
  description = "Optional explicit ACR name."
  type        = string
  default     = null
}

variable "mandatory_tags" {
  description = "Mandatory base tags required by the platform."
  type = object({
    businessunit = string
    costcentre   = string
    environment  = string
  })
}

variable "additional_tags" {
  description = "Additional tags merged into the mandatory tag set."
  type        = map(string)
  default     = {}
}

variable "sku" {
  description = "ACR SKU."
  type        = string
  default     = "Premium"
}

variable "public_network_access_enabled" {
  description = "Whether the shared registry keeps its public endpoint enabled."
  type        = bool
  default     = true
}

variable "zone_redundancy_enabled" {
  description = "Whether zone redundancy is enabled for the shared registry."
  type        = bool
  default     = true
}
