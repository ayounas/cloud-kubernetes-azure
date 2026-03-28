variable "subscription_id" {
  description = "Subscription hosting the shared DNS resources created by this root."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID used by the shared DNS root."
  type        = string
}

variable "location" {
  description = "Azure region for the shared DNS resource group."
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
  default     = "dns"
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

variable "public_zone_names" {
  description = "Public DNS zones that this repository should own."
  type        = list(string)
  default     = []
}

variable "private_zones" {
  description = "Private DNS zones this repository should own, optionally with VNet links."
  type = map(object({
    virtual_network_links = optional(map(object({
      virtual_network_id   = string
      registration_enabled = bool
      tags                 = optional(map(string), {})
    })), {})
  }))
  default = {}
}
