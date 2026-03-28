output "id" {
  description = "Key Vault resource ID."
  value       = azurerm_key_vault.this.id
}

output "name" {
  description = "Key Vault name."
  value       = azurerm_key_vault.this.name
}

output "vault_uri" {
  description = "Key Vault URI."
  value       = azurerm_key_vault.this.vault_uri
}

output "expected_secret_uris" {
  description = "URIs for secrets that external processes must populate."
  value       = local.expected_secret_uris
}

output "expected_certificate_uris" {
  description = "URIs for certificates that external processes must populate."
  value       = local.expected_certificate_uris
}

