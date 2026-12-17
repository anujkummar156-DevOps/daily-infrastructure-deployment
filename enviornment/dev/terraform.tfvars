rg-group = {
  main = {
    name     = "copilot-dev-rg"
    location = "East US"
  }
}

network = {
  main = {
    name                = "copilot-dev-vnet"
    location            = "East US"
    resource_group_name = "copilot-dev-rg"
    address_spaces      = ["10.10.0.0/16"]
  }
}

subnet = {
  main = {
    name                 = "copilot-dev-subnet"
    resource_group_name  = "copilot-dev-rg"
    virtual_network_name = "copilot-dev-vnet"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

public_ip = {
  main = {
    name                = "copilot-dev-ip"
    location            = "East US"
    resource_group_name = "copilot-dev-rg"
  }
}

nsg = {
  main = {
    name                      = "copilot-dev-nsg"
    location                  = "East US"
    resource_group_name       = "copilot-dev-rg"
    ssh_source_address_prefix = "198.51.100.10/32"
  }
}

virtual_machine = {
  main = {
    name                 = "copilot-dev-vm"
    location             = "East US"
    resource_group_name  = "copilot-dev-rg"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    admin_ssh_key        = "REPLACE_WITH_YOUR_SSH_PUBLIC_KEY"
    subnet_name          = "copilot-dev-subnet"
    virtual_network_name = "copilot-dev-vnet"
    public_ip_name       = "copilot-dev-ip"
    nsg_name             = "copilot-dev-nsg"
  }
}
