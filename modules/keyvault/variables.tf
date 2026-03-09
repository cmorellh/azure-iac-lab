variable "name" {
  description = "Base name for the Key Vault (will be truncated to 24 chars, no hyphens)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vm_principal_id" {
  description = "Object ID of the VM's System-assigned Managed Identity"
  type        = string
}

variable "admin_password" {
  description = "Admin password to store in Key Vault as a secret"
  type        = string
  sensitive   = true
  default     = "ChangeMe123!"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
