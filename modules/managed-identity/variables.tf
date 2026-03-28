variable "name" {
  description = "Name of the user-assigned managed identity."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where the identity should be created."
  type        = string
}

variable "location" {
  description = "Azure region for the identity."
  type        = string
}

variable "tags" {
  description = "Tags applied to the identity."
  type        = map(string)
  default     = {}
}

variable "federated_credentials" {
  description = "Optional federated identity credentials keyed by credential name."
  type = map(object({
    audiences = list(string)
    issuer    = string
    subject   = string
  }))
  default = {}
}
