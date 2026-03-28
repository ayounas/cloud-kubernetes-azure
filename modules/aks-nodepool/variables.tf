variable "name" {
  description = "Node pool name."
  type        = string
}

variable "kubernetes_cluster_id" {
  description = "AKS cluster ID."
  type        = string
}

variable "vm_size" {
  description = "VM size for the node pool."
  type        = string
}

variable "mode" {
  description = "Node pool mode. Use User for application pools."
  type        = string
  default     = "User"
}

variable "auto_scaling_enabled" {
  description = "Whether cluster autoscaler is enabled for this pool."
  type        = bool
  default     = true
}

variable "node_count" {
  description = "Initial node count."
  type        = number
}

variable "min_count" {
  description = "Minimum nodes when autoscaling is enabled."
  type        = number
  default     = 1
}

variable "max_count" {
  description = "Maximum nodes when autoscaling is enabled."
  type        = number
  default     = 10
}

variable "vnet_subnet_id" {
  description = "Subnet ID for the node pool."
  type        = string
}

variable "zones" {
  description = "Availability zones for the node pool."
  type        = list(string)
}

variable "os_sku" {
  description = "Node pool OS SKU."
  type        = string
  default     = "AzureLinux3"
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB."
  type        = number
}

variable "os_disk_type" {
  description = "OS disk type."
  type        = string
  default     = "Managed"
}

variable "max_pods" {
  description = "Maximum pods per node."
  type        = number
}

variable "scale_down_mode" {
  description = "Scale down behavior for the node pool."
  type        = string
  default     = "Delete"
}

variable "node_labels" {
  description = "Node labels applied to the pool."
  type        = map(string)
  default     = {}
}

variable "node_taints" {
  description = "Node taints applied to the pool."
  type        = list(string)
  default     = []
}

variable "temporary_name_for_rotation" {
  description = "Temporary node pool name used for AKS rotation operations."
  type        = string
}

variable "orchestrator_version" {
  description = "Optional node pool orchestrator version."
  type        = string
  default     = null
}

variable "upgrade_settings" {
  description = "Upgrade settings for the node pool."
  type = object({
    max_surge                     = optional(string)
    drain_timeout_in_minutes      = optional(number)
    node_soak_duration_in_minutes = optional(number)
    max_unavailable               = optional(string)
  })
  default = {
    max_surge = "33%"
  }
}

variable "tags" {
  description = "Tags applied to the node pool."
  type        = map(string)
  default     = {}
}
