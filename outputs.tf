output "resource_group_name" {
  description = "Name of the created resource group"
  value       = module.resource_group.name
}

output "vm_public_ip" {
  description = "Public IP address of the Azure VM"
  value       = module.vm.public_ip
}

output "vm_id" {
  description = "Resource ID of the Azure VM"
  value       = module.vm.vm_id
}

output "vnet_id" {
  description = "Resource ID of the Virtual Network"
  value       = module.vnet.vnet_id
}

output "key_vault_uri" {
  description = "URI of the Azure Key Vault"
  value       = module.keyvault.vault_uri
}

output "ssh_command" {
  description = "SSH command to connect to the VM"
  value       = "ssh ${var.admin_username}@${module.vm.public_ip}"
}
