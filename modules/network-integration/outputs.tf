output "subnet_id" {
  description = "Effective subnet ID used by AKS."
  value       = local.effective_subnet_id
}

output "dns_servers" {
  description = "DNS servers carried through from environment configuration."
  value       = var.dns_servers
}

output "outbound_firewall_ip_addresses" {
  description = "Enterprise firewall egress IP addresses."
  value       = var.outbound_firewall_ip_addresses
}

output "vwan_reference" {
  description = "vWAN reference metadata for documentation and downstream composition."
  value       = var.vwan_reference
}
