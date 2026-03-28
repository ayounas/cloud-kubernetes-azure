variable "subscription_id" {
  description = "Subscription ID for the non-production central IT platform resources."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID for the environment."
  type        = string
}

variable "location" {
  description = "Azure region for the environment."
  type        = string
  default     = "uksouth"
}

variable "region_short" {
  description = "Short region code used by the naming module."
  type        = string
  default     = "uks"
}

variable "name_prefix" {
  description = "Short naming prefix passed to the naming wrapper."
  type        = string
  default     = "plat"
}

variable "instance" {
  description = "Instance suffix for naming."
  type        = string
  default     = "01"
}

variable "unique_seed" {
  description = "Stable uniqueness seed used for globally unique names."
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

variable "kubernetes_version" {
  description = "AKS Kubernetes version or minor alias."
  type        = string
  default     = "1.31"
}

variable "support_plan" {
  description = "AKS support plan."
  type        = string
  default     = "AKSLongTermSupport"
}

variable "ssh_public_key" {
  description = "SSH public key required by the AKS resource contract."
  type        = string
}

variable "aks_admin_group_object_ids" {
  description = "Microsoft Entra admin group object IDs for AKS."
  type        = list(string)
}

variable "api_server_authorized_ip_ranges" {
  description = "Authorized IP ranges for the public AKS API endpoint."
  type        = list(string)
}

variable "aks_network_profile" {
  description = "Configurable AKS cluster network profile inputs."
  type = object({
    pod_cidr       = string
    service_cidr   = string
    dns_service_ip = string
    outbound_type  = string
  })
  default = {
    pod_cidr       = "172.20.0.0/16"
    service_cidr   = "10.20.0.0/16"
    dns_service_ip = "10.20.0.10"
    outbound_type  = "userDefinedRouting"
  }
}

variable "create_aks_subnet" {
  description = "Whether this environment should create its AKS subnet."
  type        = bool
  default     = false
}

variable "existing_aks_subnet_id" {
  description = "Existing AKS subnet ID used when create_aks_subnet is false."
  type        = string
  default     = null
}

variable "aks_vnet_resource_group_name" {
  description = "VNet resource group name when create_aks_subnet is true."
  type        = string
  default     = null
}

variable "aks_vnet_name" {
  description = "VNet name when create_aks_subnet is true."
  type        = string
  default     = null
}

variable "aks_subnet_name" {
  description = "AKS subnet name when create_aks_subnet is true."
  type        = string
  default     = null
}

variable "aks_subnet_address_prefixes" {
  description = "AKS subnet CIDRs when create_aks_subnet is true."
  type        = list(string)
  default     = []
}

variable "aks_subnet_service_endpoints" {
  description = "Service endpoints applied when the AKS subnet is created by this root."
  type        = list(string)
  default     = ["Microsoft.KeyVault"]
}

variable "aks_route_table_id" {
  description = "Route table attached to the AKS subnet, typically steering egress to the central firewall."
  type        = string
  default     = null
}

variable "aks_network_security_group_id" {
  description = "Network security group attached to the AKS subnet when required."
  type        = string
  default     = null
}

variable "enterprise_dns_servers" {
  description = "Enterprise DNS servers carried into outputs for documentation and future platform profile use."
  type        = list(string)
  default     = []
}

variable "outbound_firewall_ip_addresses" {
  description = "Known central outbound firewall egress IP addresses."
  type        = list(string)
  default     = []
}

variable "vwan_resource_id" {
  description = "Optional vWAN or virtual hub resource ID for documentation."
  type        = string
  default     = null
}

variable "vwan_name" {
  description = "Optional vWAN or virtual hub display name."
  type        = string
  default     = null
}

variable "shared_acr_id" {
  description = "Shared ACR resource ID used for kubelet AcrPull assignment."
  type        = string
}

variable "existing_public_dns_zone_ids" {
  description = "Existing public Azure DNS zone IDs attached to Application Routing."
  type        = list(string)
  default     = []
}

variable "existing_private_dns_zone_ids" {
  description = "Existing private Azure DNS zone IDs attached to Application Routing."
  type        = list(string)
  default     = []
}

variable "create_public_dns_zones" {
  description = "Public Azure DNS zones that this environment should create."
  type = map(object({
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "create_private_dns_zones" {
  description = "Private Azure DNS zones that this environment should create."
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

variable "application_routing_enabled" {
  description = "Whether AKS Application Routing is enabled for the cluster."
  type        = bool
  default     = true
}

variable "application_routing_default_controller" {
  description = "Default Application Routing ingress controller mode."
  type        = string
  default     = "AnnotationControlled"
}

variable "key_vault_name_override" {
  description = "Optional explicit Key Vault name."
  type        = string
  default     = null
}

variable "key_vault_public_network_access_enabled" {
  description = "Whether the AKS-specific Key Vault keeps public network access enabled."
  type        = bool
  default     = true
}

variable "key_vault_allowed_ip_cidrs" {
  description = "IP CIDRs allowed to reach the AKS-specific Key Vault when network ACLs are enabled."
  type        = list(string)
  default     = []
}

variable "key_vault_allowed_subnet_ids" {
  description = "Subnet IDs allowed to reach the AKS-specific Key Vault when network ACLs are enabled."
  type        = list(string)
  default     = []
}

variable "expected_certificate_names" {
  description = "Certificate names expected to exist in the AKS-specific Key Vault for ingress TLS."
  type        = set(string)
  default     = []
}

variable "additional_expected_key_vault_secret_names" {
  description = "Additional secret names expected to exist in the AKS-specific Key Vault."
  type        = set(string)
  default     = []
}

variable "system_node_pool" {
  description = "System node pool configuration."
  type = object({
    name                         = string
    temporary_name_for_rotation  = string
    vm_size                      = string
    auto_scaling_enabled         = bool
    node_count                   = number
    min_count                    = number
    max_count                    = number
    zones                        = list(string)
    os_sku                       = string
    os_disk_size_gb              = number
    os_disk_type                 = string
    max_pods                     = number
    only_critical_addons_enabled = bool
    scale_down_mode              = string
    node_labels                  = optional(map(string), {})
    upgrade_settings = object({
      max_surge                     = string
      drain_timeout_in_minutes      = optional(number)
      node_soak_duration_in_minutes = optional(number)
    })
  })
  default = {
    name                         = "system"
    temporary_name_for_rotation  = "sysrot"
    vm_size                      = "Standard_D4ds_v5"
    auto_scaling_enabled         = true
    node_count                   = 3
    min_count                    = 3
    max_count                    = 6
    zones                        = ["1", "2", "3"]
    os_sku                       = "AzureLinux3"
    os_disk_size_gb              = 128
    os_disk_type                 = "Managed"
    max_pods                     = 50
    only_critical_addons_enabled = false
    scale_down_mode              = "Delete"
    node_labels                  = {}
    upgrade_settings = {
      max_surge = "1"
    }
  }
}

variable "user_node_pool" {
  description = "Primary user node pool configuration."
  type = object({
    enabled                     = bool
    name                        = string
    temporary_name_for_rotation = string
    vm_size                     = string
    auto_scaling_enabled        = bool
    node_count                  = number
    min_count                   = number
    max_count                   = number
    zones                       = list(string)
    os_sku                      = string
    os_disk_size_gb             = number
    os_disk_type                = string
    max_pods                    = number
    scale_down_mode             = string
    node_labels                 = optional(map(string), {})
    node_taints                 = optional(list(string), [])
    upgrade_settings = object({
      max_surge                     = optional(string)
      drain_timeout_in_minutes      = optional(number)
      node_soak_duration_in_minutes = optional(number)
      max_unavailable               = optional(string)
    })
  })
  default = {
    enabled                     = true
    name                        = "userapps"
    temporary_name_for_rotation = "usrrot"
    vm_size                     = "Standard_D4ds_v5"
    auto_scaling_enabled        = true
    node_count                  = 3
    min_count                   = 3
    max_count                   = 6
    zones                       = ["1", "2", "3"]
    os_sku                      = "AzureLinux3"
    os_disk_size_gb             = 128
    os_disk_type                = "Managed"
    max_pods                    = 50
    scale_down_mode             = "Delete"
    node_labels                 = {}
    node_taints                 = []
    upgrade_settings = {
      max_surge = "33%"
    }
  }
}

variable "new_relic" {
  description = "Azure-side configuration for the New Relic integration."
  type = object({
    enabled                   = bool
    identity_name_override    = optional(string)
    service_account_namespace = string
    service_account_name      = string
    key_vault_secret_names = object({
      license_key = string
      account_id  = string
    })
  })
  default = {
    enabled                   = true
    service_account_namespace = "newrelic"
    service_account_name      = "newrelic-workload"
    key_vault_secret_names = {
      license_key = "newrelic-license-key"
      account_id  = "newrelic-account-id"
    }
  }
}
