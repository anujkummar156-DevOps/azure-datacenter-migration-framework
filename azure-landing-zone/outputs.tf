output "resource_group_names" {
  description = "Created CAF landing zone resource groups."
  value       = { for k, rg in azurerm_resource_group.landing_zone : k => rg.name }
}

output "log_analytics_workspace_id" {
  description = "Central Log Analytics workspace resource ID."
  value       = azurerm_log_analytics_workspace.central_logging.id
}

output "recovery_vault_id" {
  description = "Azure Migrate / Recovery Services vault ID."
  value       = azurerm_recovery_services_vault.migration_vault.id
}
