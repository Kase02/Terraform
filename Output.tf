output "resource_group_name" {
  value = azurerm_resource_group.tfstate_rg.name
}

output "storage_account_name" {
  value = azurerm_storage_account.tfstate_storage.name
}

output "virtual_network_id" {
  value = azurerm_virtual_network.tfstate_vnet.id
}

output "subnet_id" {
  value = azurerm_subnet.tfstate_subnet.id
}

output "public_ip_address" {
  value = azurerm_public_ip.tfstate_public_ip.ip_address
}

output "vm_ids" {
  value = azurerm_linux_virtual_machine.tfstate_vm[*].id
}

output "vm_names" {
  value = azurerm_linux_virtual_machine.tfstate_vm[*].name
}

output "load_balancer_id" {
  value = azurerm_lb.tfstate_lb.id
}