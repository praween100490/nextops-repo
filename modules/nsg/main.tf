resource "azurerm_network_security_group" "nsg" {

  name                = var.network_security_group_name
  location            = var.location
  resource_group_name = var.resource_group_name

}
resource "azurerm_network_security_rule" "web_http" {

  name = "allow-http"

  priority = 100

  direction = "Inbound"

  access = "Allow"

  protocol = "Tcp"

  source_port_range = "*"

  destination_port_range = "80"

  source_address_prefix = "*"

  destination_address_prefix = "*"

  resource_group_name = var.resource_group_name

  network_security_group_name = azurerm_network_security_group.nsg.name
}