variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
}

variable "location" {
  description = "Location where resources are deployed"
  type        = string

  validation {
    condition     = contains(["Southeast Asia"], var.location)
    error_message = "Only 'Southeast Asia' is allowed."
  }
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
  default     = "terraform-vnet"
}

variable "address_space" {
  description = "Address space for VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "app_subnet_name" {
  type    = string
  default = "application-subnet"
}

variable "app_subnet_prefixes" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

variable "mgmt_subnet_name" {
  type    = string
  default = "management-subnet"
}

variable "mgmt_subnet_prefixes" {
  type    = list(string)
  default = ["10.0.2.0/24"]
}

variable "nsg_name" {
  type    = string
  default = "app-nsg"
}

variable "nsg_rules" {
  description = "NSG security rules"
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))

  default = [
    {
      name                       = "Allow-LB-HTTP"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "AzureLoadBalancer"
      destination_address_prefix = "*"
    },
    {
      name                       = "Allow-LB-HTTPS"
      priority                   = 101
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "AzureLoadBalancer"
      destination_address_prefix = "*"
    }
  ]
}

variable "environment" {
  description = "Deployment environment (dev, stage, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, stage, or prod."
  }
}

variable "vm_sizes" {
  description = "VM sizes per environment"
  type        = map(string)

  default = {
    dev   = "Standard_B1s"
    stage = "Standard_B2s"
    prod  = "Standard_B2ms"
  }
}
