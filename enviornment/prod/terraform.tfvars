rg-group = {
  main = {
    name     = "copilot-prod-rg"
    location = "East US"
  }
}

network = {
  main = {
    name                = "copilot-prod-vnet"
    location            = "East US"
    resource_group_name = "copilot-prod-rg"
    address_spaces      = ["10.20.0.0/16"]
  }
}

subnet = {
  main = {
    name                 = "copilot-prod-subnet"
    resource_group_name  = "copilot-prod-rg"
    virtual_network_name = "copilot-prod-vnet"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

public_ip = {
  main = {
    name                = "copilot-prod-ip"
    location            = "East US"
    resource_group_name = "copilot-prod-rg"
  }
}

nsg = {
  main = {
    name                      = "copilot-prod-nsg"
    location                  = "East US"
    resource_group_name       = "copilot-prod-rg"
    ssh_source_address_prefix = "198.51.100.10/32"
  }
}

virtual_machine = {
  main = {
    name                 = "copilot-prod-vm"
    location             = "East US"
    resource_group_name  = "copilot-prod-rg"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    admin_ssh_key        = "REPLACE_WITH_YOUR_SSH_PUBLIC_KEY"
    subnet_name          = "copilot-prod-subnet"
    virtual_network_name = "copilot-prod-vnet"
    public_ip_name       = "copilot-prod-ip"
    nsg_name             = "copilot-prod-nsg"
  }
}
