resource_group_name = "rg-dev"
location            = "Central India"
vnet_name           = "vnet-dev"
address_space       = ["10.0.0.0/16"]
subnets = [
  {
    name = "web-subnet"
    address_prefixes = [
      "10.0.1.0/24"
    ]
  },
  {
    name = "app-subnet"
    address_prefixes = [
      "10.0.2.0/24"
    ]
  },
  {
    name = "db-subnet"
    address_prefixes = [
      "10.0.3.0/24"
    ]
  },
  {
    name = "AzureBastionSubnet"
    address_prefixes = [
      "10.0.4.0/26"
    ]
  }
]
nsg = {
  web-subnet = {
    name = "web-nsg"
  }

  app-subnet = {
    name = "app-nsg"
  }

  db-subnet = {
    name = "db-nsg"
  }
}
admin_username = "azureuser"

vms = {
  frontend = {
    name    = "frontend-vm"
    subnet  = "web-subnet"
    vm_size = "Standard_B1s"
  }

  backend = {
    name    = "backend-vm"
    subnet  = "app-subnet"
    vm_size = "Standard_B1s"
  }

  database = {
    name    = "database-vm"
    subnet  = "db-subnet"
    vm_size = "Standard_B1s"
  }
}