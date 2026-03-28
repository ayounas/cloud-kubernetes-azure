output "id" {
  description = "Resource ID of the managed identity."
  value       = azurerm_user_assigned_identity.this.id
}

output "name" {
  description = "Managed identity name."
  value       = azurerm_user_assigned_identity.this.name
}

output "client_id" {
  description = "Managed identity client ID."
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Managed identity principal ID."
  value       = azurerm_user_assigned_identity.this.principal_id
}

output "federated_identity_credentials" {
  description = "Federated identity credentials created for the identity."
  value = {
    for name, credential in azurerm_federated_identity_credential.this : name => {
      id       = credential.id
      audience = credential.audience
      issuer   = credential.issuer
      subject  = credential.subject
    }
  }
}
