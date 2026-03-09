locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

module "resource_group" {
  source = "./modules/resource_group"

  name     = "${var.project_name}-rg"
  location = var.location
  tags     = local.common_tags
}

module "vnet" {
  source = "./modules/vnet"

  name                = "${var.project_name}-vnet"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  address_space       = ["10.0.0.0/16"]
  subnet_name         = "${var.project_name}-subnet"
  subnet_prefix       = "10.0.1.0/24"
  tags                = local.common_tags
}

module "nsg" {
  source = "./modules/nsg"

  name                = "${var.project_name}-nsg"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.vnet.subnet_id
  allowed_ssh_cidr    = var.allowed_ssh_cidr
  tags                = local.common_tags
}

module "vm" {
  source = "./modules/vm"

  name                = "${var.project_name}-vm"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.vnet.subnet_id
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  ssh_public_key_path = var.ssh_public_key_path
  tags                = local.common_tags
}

module "keyvault" {
  source = "./modules/keyvault"

  name                = "${var.project_name}-kv"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vm_principal_id     = module.vm.principal_id
  tags                = local.common_tags
}
