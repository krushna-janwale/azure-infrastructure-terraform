output "private_ip_address" {
  value = azurerm_network_interface.main.private_ip_address
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.main.id
}

output "vm_identity" {
  value = azurerm_linux_virtual_machine.main.identity[0].principal_id
}
