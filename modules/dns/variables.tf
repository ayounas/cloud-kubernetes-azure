variable "create_public_zones" {
  description = "Public Azure DNS zones this module should create. The map key is the zone name."
  type = map(object({
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "create_private_zones" {
  description = "Private Azure DNS zones this module should create. The map key is the zone name."
  type = map(object({
    resource_group_name = string
    tags                = optional(map(string), {})
    virtual_network_links = optional(map(object({
      virtual_network_id   = string
      registration_enabled = bool
      tags                 = optional(map(string), {})
    })), {})
  }))
  default = {}
}

variable "existing_public_zone_ids" {
  description = "Pre-existing public Azure DNS zone IDs to expose alongside zones created by this module."
  type        = list(string)
  default     = []
}

variable "existing_private_zone_ids" {
  description = "Pre-existing private Azure DNS zone IDs to expose alongside zones created by this module."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Base tags applied to created DNS resources."
  type        = map(string)
  default     = {}
}
