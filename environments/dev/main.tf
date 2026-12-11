module "resource_group" {
  source              = "../../modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location

}
module "virtual_network" {
  source              = "../../modules/virtual_network"
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = var.vnet_name
  location            = var.location
  address_space       = var.address_space

}
module "subnet" {
  source = "../../modules/subnet"

  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = module.virtual_network.virtual_network_name
  subnets              = var.subnets
}
module "network_security_group" {
  for_each = var.nsg

  source = "../../modules/nsg"

  network_security_group_name = each.value.name
  location                    = var.location
  resource_group_name         = module.resource_group.resource_group_name
}
resource "azurerm_subnet_network_security_group_association" "association" {

  for_each = var.nsg

  subnet_id = module.subnet.subnet_ids[each.key]

  network_security_group_id = module.network_security_group[each.key].nsg_id

}
module "vm" {

  for_each = var.vms

  source = "../../modules/vm"

  vm_name = each.value.name

  location = var.location

  resource_group_name = module.resource_group.resource_group_name

  subnet_id = module.subnet.subnet_ids[each.value.subnet]

  vm_size = each.value.vm_size

  admin_username = var.admin_username

  admin_ssh_key = file("~/.ssh/id_ed25519.pub")

}
module "bastion" {

  source = "../../modules/bastion"


  bastion_name = "bastion-nextops-dev"

  location = var.location


  resource_group_name = module.resource_group.resource_group_name


  subnet_id = module.subnet.subnet_ids["AzureBastionSubnet"]

}