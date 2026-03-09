output "vm_id" {
  description = "Resource ID of the Azure VM"
  value       = azurerm_linux_virtual_machine.this.id
}

output "public_ip" {
  description = "Public IP address of the VM"
  value       = azurerm_public_ip.this.ip_address
}

output "private_ip" {
  description = "Private IP address of the VM"
  value       = azurerm_network_interface.this.private_ip_address
}

output "principal_id" {
  description = "Object ID of the VM's System-assigned Managed Identity (used for Key Vault RBAC)"
  value       = azurerm_linux_virtual_machine.this.identity[0].principal_id
}
