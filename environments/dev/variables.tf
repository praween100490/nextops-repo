variable "resource_group_name" {
  type = string

}
variable "location" {
  type = string

}
variable "vnet_name" {
  type = string

}
variable "address_space" {
  type = list(string)

}
variable "subnets" {
  type = list(object({
    name             = string
    address_prefixes = list(string)
  }))
}

variable "nsg" {
  type = map(object({
    name = string
  }))
}
variable "admin_username" {
  type = string
}

variable "vms" {
  type = map(object({
    name    = string
    subnet  = string
    vm_size = string
  }))
}