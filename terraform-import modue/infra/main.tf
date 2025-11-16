resource "azurerm_resource_group" "my_import_rg" {
  name     = "yusuf-rg-ntwrk"
  location = "Central US"   # ya jo bhi actual RG location hai
}
resource "azurerm_storage_account" "myimportstorage" {
  name                     = "yusufstrgacc01"
  resource_group_name      = azurerm_resource_group.my_import_rg.name
  location                 = azurerm_resource_group.my_import_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_linux_virtual_machine" "myvm01" {
  name                = "my-vm-1"
  resource_group_name = azurerm_resource_group.my_import_rg.name
  location            = azurerm_resource_group.my_import_rg.location
  size                = "Standard_B1s"
  admin_username      = "azureuser"
  network_interface_ids = [
    # Add NIC id after import
  ]
  admin_password = "Terraform@123!"   # Only for demo, use Key Vault in prod

  os_disk {
    name                 = "myvm01-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }
}
