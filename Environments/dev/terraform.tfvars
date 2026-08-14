resource_group = {
  "rg2" = {
    name     = "rg-dev-networking-001"
    location = "centralindia"
  }
  "rg3" = {
    name     = "rg-dev-identity-001"
    location = "centralindia"
  }
  "rg4" = {
    name     = "rg-dev-security-001"
    location = "centralindia"
  }
  "rg5" = {
    name     = "rg-dev-management-001"
    location = "centralindia"
  }
}

virtual_network = {
  "vnet1" = {
    name          = "vnet-dev-networking-001"
    rg_key        = "rg2"
    address_space = ["10.0.0.0/16"]
  }
}

subnet = {
  "subnet1" = {
    name             = "ApplicationGatewaySubnet"
    vnet_key         = "vnet1"
    rg_key           = "rg2"
    address_prefixes = ["10.0.0.0/24"]
  }
  "subnet2" = {
    name             = "FrontendSubnet"
    vnet_key         = "vnet1"
    rg_key           = "rg2"
    address_prefixes = ["10.0.1.0/24"]
  }
  "subnet3" = {
    name             = "BackendSubnet"
    vnet_key         = "vnet1"
    rg_key           = "rg2"
    address_prefixes = ["10.0.2.0/24"]
  }
  "subnet4" = {
    name             = "DatabaseSubnet"
    vnet_key         = "vnet1"
    rg_key           = "rg2"
    address_prefixes = ["10.0.3.0/24"]
  }
  "subnet5" = {
    name             = "AzureBastionSubnet"
    vnet_key         = "vnet1"
    rg_key           = "rg2"
    address_prefixes = ["10.0.4.0/24"]
  }
}

nsg = {
  "nsg1" = {
    name   = "nsg-appgw"
    rg_key = "rg2"
  }
  "nsg2" = {
    name   = "nsg-frontend"
    rg_key = "rg2"
  }
  "nsg3" = {
    name   = "nsg-backend"
    rg_key = "rg2"
  }
  "nsg4" = {
    name   = "nsg-database"
    rg_key = "rg2"
  }
  "nsg5" = {
    name   = "nsg-bastion"
    rg_key = "rg2"
  }
}

nsg_association = {
  appgw = {
    subnet_key = "subnet1"
    nsg_key    = "nsg1"
  }

  frontend = {
    subnet_key = "subnet2"
    nsg_key    = "nsg2"
  }

  backend = {
    subnet_key = "subnet3"
    nsg_key    = "nsg3"
  }

  database = {
    subnet_key = "subnet4"
    nsg_key    = "nsg4"
  }

  # bastion = {
  #   subnet_key = "subnet5"
  #   nsg_key    = "nsg5"
  # }
}

pip = {
  "pip1" = {
    name   = "pip-nat-dev-001"
    rg_key = "rg2"
  }

  pip2 = {
    name   = "pip-appgw-dev-001"
    rg_key = "rg2"
  }
}

nat = {
  nat1 = {
    name   = "nat-dev-001"
    rg_key = "rg2"
  }
}

pip_nat_assoc = {
  "assoc1" = {
    nat_key = "nat1"
    pip_key = "pip1"
  }
}

subnet_nat_assoc = {
  "assoc1" = {
    subnet_key = "subnet2"
    nat_key    = "nat1"
  }
  "assoc2" = {
    subnet_key = "subnet3"
    nat_key    = "nat1"
  }
}

nic = {
  "nic1" = {
    name                          = "nic-fe-01"
    rg_key                        = "rg2"
    subnet_key                    = "subnet2"
    private_ip_address_allocation = "Dynamic"
  }
  "nic2" = {
    name                          = "nic-fe-02"
    rg_key                        = "rg2"
    subnet_key                    = "subnet2"
    private_ip_address_allocation = "Dynamic"
  }
  "nic3" = {
    name                          = "nic-be-01"
    rg_key                        = "rg2"
    subnet_key                    = "subnet3"
    private_ip_address_allocation = "Dynamic"
  }
  "nic4" = {
    name                          = "nic-be-02"
    rg_key                        = "rg2"
    subnet_key                    = "subnet3"
    private_ip_address_allocation = "Dynamic"
  }
}

vm = {
  frontend01 = {
    name            = "vm-fe-01"
    rg_key          = "rg2"
    nic_key         = "nic1"
    size            = "Standard_B2s"
    admin_username  = "azureuser"
    public_key_path = "~/.ssh/id_rsa.pub"
  }
  frontend02 = {
    name            = "vm-fe-02"
    rg_key          = "rg2"
    nic_key         = "nic2"
    size            = "Standard_B2s"
    admin_username  = "azureuser"
    public_key_path = "~/.ssh/id_rsa.pub"
  }
  backend01 = {
    name            = "vm-be-01"
    rg_key          = "rg2"
    nic_key         = "nic3"
    size            = "Standard_B2s"
    admin_username  = "azureuser"
    public_key_path = "~/.ssh/id_rsa.pub"
  }
  backend02 = {
    name            = "vm-be-02"
    rg_key          = "rg2"
    nic_key         = "nic4"
    size            = "Standard_B2s"
    admin_username  = "azureuser"
    public_key_path = "~/.ssh/id_rsa.pub"
  }
}
lb = {

  frontend = {
    name               = "ilb-dev-001"
    rg_key             = "rg2"
    subnet_key         = "subnet2"
    private_ip_address = "10.0.1.10"
  }
}

backend_pool = {
  "pool1" = {
    name   = "backend-pool-dev-001"
    lb_key = "frontend"
  }
}

lb_probe = {
  http = {
    name   = "http-probe"
    lb_key = "frontend"
    port   = 80
  }
}

lb_rule = {
  rule1 = {
    lb_key                         = "frontend"
    name                           = "lb-rule-http"
    frontend_ip_configuration_name = "frontend"
    backend_pool_key               = "pool1"
    probe_key                      = "http"
    frontend_port                  = 80
    backend_port                   = 80
    protocol                       = "Tcp"
  }
}