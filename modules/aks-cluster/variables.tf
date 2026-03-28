variable "name" {
  description = "AKS cluster name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group hosting the AKS control plane."
  type        = string
}

variable "location" {
  description = "Azure region for AKS."
  type        = string
}

variable "dns_prefix" {
  description = "AKS DNS prefix for the public API FQDN."
  type        = string
}

variable "node_resource_group_name" {
  description = "Optional explicit node resource group name."
  type        = string
  default     = null
}

variable "kubernetes_version" {
  description = "Kubernetes version or minor alias."
  type        = string
  default     = "1.31"
}

variable "sku_tier" {
  description = "AKS SKU tier. Standard includes the uptime SLA."
  type        = string
  default     = "Standard"
}

variable "support_plan" {
  description = "AKS support plan."
  type        = string
  default     = "KubernetesOfficial"
}

variable "automatic_upgrade_channel" {
  description = "AKS control plane auto-upgrade channel."
  type        = string
  default     = "patch"
}

variable "node_os_upgrade_channel" {
  description = "Node OS image update channel."
  type        = string
  default     = "NodeImage"
}

variable "admin_username" {
  description = "Linux admin username required by the AKS resource contract."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key required by the AKS resource contract."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID used for AKS-managed Azure AD integration."
  type        = string
}

variable "admin_group_object_ids" {
  description = "Microsoft Entra group object IDs granted AKS admin access through Azure RBAC for Kubernetes."
  type        = list(string)
}

variable "api_server_authorized_ip_ranges" {
  description = "Authorized IP ranges for the public AKS API endpoint."
  type        = list(string)
}

variable "network_profile" {
  description = "AKS network profile settings."
  type = object({
    subnet_id           = string
    network_plugin      = optional(string, "azure")
    network_plugin_mode = optional(string, "overlay")
    network_policy      = optional(string, "cilium")
    network_data_plane  = optional(string, "cilium")
    load_balancer_sku   = optional(string, "standard")
    outbound_type       = optional(string, "userDefinedRouting")
    pod_cidr            = string
    service_cidr        = string
    dns_service_ip      = string
    load_balancer_profile = optional(object({
      outbound_ports_allocated = optional(number)
      idle_timeout_in_minutes  = optional(number)
    }), null)
  })
}

variable "default_node_pool" {
  description = "Configuration for the AKS system node pool."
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
}

variable "key_vault_secrets_provider" {
  description = "AKS Key Vault Secrets Provider add-on settings."
  type = object({
    secret_rotation_enabled  = bool
    secret_rotation_interval = string
  })
  default = {
    secret_rotation_enabled  = true
    secret_rotation_interval = "2m"
  }
}

variable "web_app_routing" {
  description = "AKS Application Routing add-on configuration."
  type = object({
    enabled                  = bool
    dns_zone_ids             = list(string)
    default_nginx_controller = string
  })
}

variable "tags" {
  description = "Tags applied to the cluster."
  type        = map(string)
  default     = {}
}
