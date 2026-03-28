variable "name" {
  description = "Key Vault name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the Key Vault."
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID that owns the vault."
  type        = string
}

variable "sku_name" {
  description = "Key Vault SKU."
  type        = string
  default     = "standard"
}

variable "public_network_access_enabled" {
  description = "Whether the Key Vault keeps public network access enabled."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention in days."
  type        = number
  default     = 90
}

variable "expected_secret_names" {
  description = "Secret names that are expected to be populated outside Terraform."
  type        = set(string)
  default     = []
}

variable "expected_certificate_names" {
  description = "Certificate names expected to be managed outside Terraform or by a future certificate automation flow."
  type        = set(string)
  default     = []
}

variable "network_acls" {
  description = "Optional network ACL configuration for the Key Vault."
  type = object({
    bypass                     = string
    default_action             = string
    ip_rules                   = list(string)
    virtual_network_subnet_ids = list(string)
  })
  default = null
}

variable "tags" {
  description = "Tags applied to the Key Vault."
  type        = map(string)
  default     = {}
}
