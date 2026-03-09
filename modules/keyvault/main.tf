data "azurerm_client_config" "current" {}

# Azure Key Vault — equivalent to AWS SSM Parameter Store (SecureString) + Secrets Manager
resource "azurerm_key_vault" "this" {
  # Key Vault names must be globally unique and 3-24 chars
  name                        = substr(replace(var.name, "-", ""), 0, 24)
  resource_group_name         = var.resource_group_name
  location                    = var.location
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  sku_name                    = "standard"
  tags                        = var.tags

  # Grant the deploying identity full admin access
  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    secret_permissions = [
      "Get", "List", "Set", "Delete", "Purge", "Recover"
    ]
  }

  # Grant the VM's Managed Identity read access to secrets
  # Equivalent to AWS: IAM Role with SSM:GetParameter policy attached to EC2
  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = var.vm_principal_id

    secret_permissions = [
      "Get", "List"
    ]
  }
}

# Store admin password as a Key Vault secret
resource "azurerm_key_vault_secret" "admin_password" {
  name         = "vm-admin-password"
  value        = var.admin_password
  key_vault_id = azurerm_key_vault.this.id

  tags = var.tags
}
