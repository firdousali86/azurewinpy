output "resource_group_name" {
  description = "Resource group containing the Windows development workstation."
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "Name of the provisioned Windows VM."
  value       = azurerm_windows_virtual_machine.main.name
}

output "public_ip_address" {
  description = "Public IP address to use for RDP connections."
  value       = azurerm_public_ip.main.ip_address
}

output "public_fqdn" {
  description = "DNS name associated with the public IP, when configured."
  value       = azurerm_public_ip.main.fqdn
}

output "admin_username" {
  description = "Administrator username for the VM."
  value       = var.admin_username
}

output "admin_password" {
  description = "Administrator password for the VM. Stored here only when auto-generated."
  value       = local.admin_password
  sensitive   = true
}

output "rdp_connection_command" {
  description = "Convenience command to open an RDP session from Windows."
  value       = "mstsc /v:${azurerm_public_ip.main.ip_address}"
}
