variable "create_subnet" {
  description = "When true, create the AKS subnet inside an existing virtual network. When false, consume an existing subnet ID."
  type        = bool
  default     = false
}

variable "existing_subnet_id" {
  description = "Existing subnet ID to use when create_subnet is false."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group of the existing virtual network when create_subnet is true."
  type        = string
  default     = null
}

variable "virtual_network_name" {
  description = "Virtual network name when create_subnet is true."
  type        = string
  default     = null
}

variable "subnet_name" {
  description = "Subnet name when create_subnet is true."
  type        = string
  default     = null
}

variable "subnet_address_prefixes" {
  description = "Address prefixes used when create_subnet is true."
  type        = list(string)
  default     = []
}

variable "route_table_id" {
  description = "Optional route table ID to associate with the subnet."
  type        = string
  default     = null
}

variable "network_security_group_id" {
  description = "Optional network security group ID to associate with the subnet."
  type        = string
  default     = null
}

variable "service_endpoints" {
  description = "Service endpoints to configure when the subnet is created in this module."
  type        = list(string)
  default     = []
}

variable "dns_servers" {
  description = "DNS servers inherited from the enterprise network design. This module does not apply them, but exposes them to keep networking assumptions explicit."
  type        = list(string)
  default     = []
}

variable "outbound_firewall_ip_addresses" {
  description = "Central outbound firewall egress IPs used by downstream modules such as Key Vault network ACLs and API server authorized IPs."
  type        = list(string)
  default     = []
}

variable "vwan_reference" {
  description = "Optional vWAN or virtual hub metadata carried for documentation and outputs."
  type = object({
    resource_id = string
    name        = string
  })
  default = null
}

