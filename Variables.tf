variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "storage_account_name" {
  description = "Terraform state storage account"
  type        = string
}

variable "storage_container_name" {
  description = "Terraform state container"
  type        = string
}

variable "cosmosdb_account_name" {
  description = "Cosmos DB account name"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for VNet"
  type        = list(string)
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "subnet_prefixes" {
  description = "Subnet prefixes"
  type        = list(string)
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
}

variable "vm_names" {
  description = "List of VM names"
  type        = list(string)
}

variable "nic_names" {
  description = "List of NIC names"
  type        = list(string)
}

variable "public_ip_name" {
  description = "Public IP name"
  type        = string
}

variable "load_balancer_name" {
  description = "Load balancer name"
  type        = string
}