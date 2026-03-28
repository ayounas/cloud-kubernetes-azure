variable "prefix" {
  description = "Optional short prefix applied before the official Azure naming suffix list."
  type        = string
  default     = null
}

variable "application_name" {
  description = "Short application or platform code used in resource names."
  type        = string
}

variable "environment" {
  description = "Environment identifier, for example prod or nonprod."
  type        = string
}

variable "region_short" {
  description = "Short region code used in names, for example uks."
  type        = string
}

variable "instance" {
  description = "Instance discriminator to leave room for future sibling deployments."
  type        = string
  default     = "01"
}

variable "unique_seed" {
  description = "Stable uniqueness seed used by the official naming module for globally unique resources."
  type        = string
  default     = ""
}

variable "unique_length" {
  description = "Length of the uniqueness suffix used for globally unique resource names."
  type        = number
  default     = 4

  validation {
    condition     = var.unique_length >= 3 && var.unique_length <= 8
    error_message = "unique_length must be between 3 and 8 characters."
  }
}
