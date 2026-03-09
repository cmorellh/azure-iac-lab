variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "East US"
}

variable "project_name" {
  description = "Project name used for resource naming and tagging"
  type        = string
  default     = "azure-iac-lab"
}

variable "environment" {
  description = "Environment tag value"
  type        = string
  default     = "dev"
}

variable "vm_size" {
  description = "Azure VM size (Standard_B1s is free-tier eligible)"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Admin username for the Azure VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key file for VM authentication"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into the VM (restrict to your IP in production)"
  type        = string
  default     = "0.0.0.0/0"
}
