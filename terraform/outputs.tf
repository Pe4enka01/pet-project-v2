output "app_url" {
  description = "Public URL of the deployed application"
  value       = "http://${azurerm_container_group.app.fqdn}:5000"
}

output "app_ip" {
  description = "Public IP address of the container group"
  value       = azurerm_container_group.app.ip_address
}

output "resource_group_name" {
  description = "Name of the Azure resource group"
  value       = azurerm_resource_group.main.name
}
