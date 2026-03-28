output "ids" {
  description = "Created role assignment resource IDs keyed by assignment name."
  value       = { for name, assignment in azurerm_role_assignment.this : name => assignment.id }
}

output "catalog" {
  description = "Normalized permission catalog to mirror into repository documentation."
  value = {
    for name, assignment in var.assignments : name => {
      principal = assignment.principal_description
      role      = assignment.role_definition_name
      scope     = assignment.scope
      why       = assignment.rationale
    }
  }
}
