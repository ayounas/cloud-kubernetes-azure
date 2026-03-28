resource "azurerm_role_assignment" "this" {
  for_each = var.assignments

  scope                = each.value.scope
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
  condition            = try(each.value.condition, null)
  condition_version    = try(each.value.condition_version, null)
}
