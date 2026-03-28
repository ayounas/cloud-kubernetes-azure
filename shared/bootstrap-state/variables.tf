variable "subscription_id" {
  description = "Shared IT services subscription used to host the Terraform backend."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID used by the backend resources."
  type        = string
}

variable "location" {
  description = "Azure region for the backend resources."
  type        = string
  default     = "uksouth"
}

variable "name_prefix" {
  description = "Short naming prefix passed to the naming wrapper."
  type        = string
  default     = "plat"
}

variable "application_name" {
  description = "Application or platform name used in the shared backend resource names."
  type        = string
  default     = "tfstate"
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
  description = "Stable uniqueness seed for globally unique backend names."
  type        = string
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

variable "state_container_name" {
  description = "Blob container name used for Terraform state."
  type        = string
  default     = "tfstate"
}

variable "state_data_contributors" {
  description = "Principals that should get Storage Blob Data Contributor on the backend storage account."
  type = map(object({
    principal_id          = string
    principal_description = string
  }))
  default = {}
}
