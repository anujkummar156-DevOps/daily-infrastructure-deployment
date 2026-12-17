rg-group = {
  main = {
    name     = "copilot-qa-rg"
    location = "East US"
  }
}

network = {
  main = {
    name                = "copilot-qa-vnet"
    location            = "East US"
    resource_group_name = "copilot-qa-rg"
    address_spaces      = ["10.30.0.0/16"]
  }
}

subnet = {
  main = {
    name                 = "copilot-qa-subnet"
    resource_group_name  = "copilot-qa-rg"
    virtual_network_name = "copilot-qa-vnet"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

public_ip = {
  main = {
    name                = "copilot-qa-ip"
    location            = "East US"
    resource_group_name = "copilot-qa-rg"
  }
}

nsg = {
  main = {
    name                      = "copilot-qa-nsg"
    location                  = "East US"
    resource_group_name       = "copilot-qa-rg"
    ssh_source_address_prefix = "198.51.100.10/32"
  }
}

virtual_machine = {
  main = {
    name                 = "copilot-qa-vm"
    location             = "East US"
    resource_group_name  = "copilot-qa-rg"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    admin_ssh_key        = "REPLACE_WITH_YOUR_SSH_PUBLIC_KEY"
    subnet_name          = "copilot-qa-subnet"
    virtual_network_name = "copilot-qa-vnet"
    public_ip_name       = "copilot-qa-ip"
    nsg_name             = "copilot-qa-nsg"
  }
}
