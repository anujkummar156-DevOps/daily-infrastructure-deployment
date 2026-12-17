module "resource_group" {
  source   = "../../modules/azurerm_resource_group"
  rg-group = var.rg-group
}

module "virtual_network" {
  source     = "../../modules/azurerm_virtual_network"
  network    = var.network
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  subnet     = var.subnet
  depends_on = [module.virtual_network]
}

module "public_ip" {
  source     = "../../modules/azurerm_public_ip"
  public_ip  = var.public_ip
  depends_on = [module.resource_group]
}

module "nsg" {
  source     = "../../modules/azurerm_network_security_group"
  nsg        = var.nsg
  depends_on = [module.resource_group]
}

module "virtual_machine" {
  source          = "../../modules/azurerm_virtual_machine"
  virtual_machine = var.virtual_machine
  depends_on      = [module.subnet, module.public_ip, module.nsg]
}
