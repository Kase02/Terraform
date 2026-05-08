# Resource Group

resource "azurerm_resource_group" "tfstate_rg" {
  name     = var.resource_group_name
  location = var.location
}

# Storage Account

resource "azurerm_storage_account" "tfstate_storage" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.tfstate_rg.name
  location                 = azurerm_resource_group.tfstate_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Storage Containers

resource "azurerm_storage_container" "tfstate_container" {
  name                  = var.storage_container_name
  storage_account_id    = azurerm_storage_account.tfstate_storage.id
  container_access_type = "private"
}

# Cosmos DB

resource "azurerm_cosmosdb_account" "tfstate_cosmos" {
  name                = var.cosmosdb_account_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB"

  consistency_policy {
    consistency_level       = "Session"
    max_interval_in_seconds = 5
    max_staleness_prefix    = 100
  }

  geo_location {
    location          = azurerm_resource_group.tfstate_rg.location
    failover_priority = 0
  }
}

# Virtual Network

resource "azurerm_virtual_network" "tfstate_vnet" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
}

# Subnet

resource "azurerm_subnet" "tfstate_subnet" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.tfstate_rg.name
  virtual_network_name = azurerm_virtual_network.tfstate_vnet.name
  address_prefixes     = var.subnet_prefixes
}

# Dynamic NIC using count

resource "azurerm_network_interface" "tfstate_nic" {
  count               = length(var.nic_names)

  name                = var.nic_names[count.index]
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.tfstate_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

# Dynamic VM creation using Count

resource "azurerm_linux_virtual_machine" "tfstate_vm" {
  count               = length(var.vm_names)

  name                = var.vm_names[count.index]
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  location            = azurerm_resource_group.tfstate_rg.location
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.tfstate_nic[count.index].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }
}

# Public IP

resource "azurerm_public_ip" "tfstate_public_ip" {
  name                = var.public_ip_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  allocation_method   = "Dynamic"
}

# Load Balancer

resource "azurerm_lb" "tfstate_lb" {
  name                = var.load_balancer_name
  location            = azurerm_resource_group.tfstate_rg.location
  resource_group_name = azurerm_resource_group.tfstate_rg.name
  sku                 = "Basic"

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.tfstate_public_ip.id
  }
}