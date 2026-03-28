locals {
  environment_code = "nonprod"
  workload_name    = "centralit"

  tags = merge({
    businessunit = var.mandatory_tags.businessunit
    costcentre   = var.mandatory_tags.costcentre
    environment  = var.mandatory_tags.environment
  }, var.additional_tags)

  application_routing_dns_zone_ids = concat(module.dns.public_zone_ids, module.dns.private_zone_ids)

  key_vault_ip_allow_list = distinct(concat(
    var.key_vault_allowed_ip_cidrs,
    var.outbound_firewall_ip_addresses,
  ))

  key_vault_network_acls = (
    length(local.key_vault_ip_allow_list) > 0 || length(var.key_vault_allowed_subnet_ids) > 0
    ) ? {
    bypass                     = "AzureServices"
    default_action             = "Deny"
    ip_rules                   = local.key_vault_ip_allow_list
    virtual_network_subnet_ids = var.key_vault_allowed_subnet_ids
  } : null

  expected_key_vault_secret_names = setunion(
    var.additional_expected_key_vault_secret_names,
    toset([
      var.new_relic.key_vault_secret_names.license_key,
      var.new_relic.key_vault_secret_names.account_id,
    ]),
  )

  vwan_reference = var.vwan_resource_id == null ? null : {
    resource_id = var.vwan_resource_id
    name        = coalesce(var.vwan_name, "vwan-reference")
  }
}
