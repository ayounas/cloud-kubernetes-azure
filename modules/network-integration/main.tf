locals {
  effective_subnet_id = var.create_subnet ? azurerm_subnet.this[0].id : var.existing_subnet_id
}

resource "azurerm_subnet" "this" {
  count = var.create_subnet ? 1 : 0

  name                 = var.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.virtual_network_name
  address_prefixes     = var.subnet_address_prefixes
  service_endpoints    = var.service_endpoints
}

resource "azurerm_subnet_route_table_association" "this" {
  count = var.route_table_id == null ? 0 : 1

  subnet_id      = local.effective_subnet_id
  route_table_id = var.route_table_id
}

resource "azurerm_subnet_network_security_group_association" "this" {
  count = var.network_security_group_id == null ? 0 : 1

  subnet_id                 = local.effective_subnet_id
  network_security_group_id = var.network_security_group_id
}
