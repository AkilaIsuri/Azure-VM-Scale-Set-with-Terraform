resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = "vmss-terraform"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  # VM size based on environment (dev, stage, prod)
  sku       = lookup(var.vm_sizes, var.environment)
  instances = 3

  # Admin user
  admin_username = "azureuser"

  # SSH key authentication
  admin_ssh_key {
    username   = "azureuser"
    public_key = file(".ssh/key.pub")
  }

  # Ubuntu 20.04 LTS (Focal)
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }

  # OS disk configuration
  os_disk {
    storage_account_type = "Premium_LRS"
    caching              = "ReadWrite"
  }

  # Network configuration
  network_interface {
    name    = "nic"
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = azurerm_subnet.app_subnet.id

      # Attach to Load Balancer backend pool
      load_balancer_backend_address_pool_ids = [
        azurerm_lb_backend_address_pool.bepool.id
      ]
    }
  }

  # Run startup script
  custom_data = base64encode(file("user-data.sh"))

  # Prevent recreation when instance count changes
  lifecycle {
    ignore_changes = [
      instances
    ]
  }
}
