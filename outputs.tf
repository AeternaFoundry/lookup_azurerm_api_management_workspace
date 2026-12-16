output "api_management_workspace_lookup_id" {
  description = "Map of id values across all api_management_workspace_lookup, keyed the same as var.api_management_workspace_lookup except keys with no id are omitted"
  value       = { for k, v in data.azurerm_api_management_workspace.api_management_workspace_lookup : k => v.id if v.id != null && length(v.id) > 0 }
}
output "api_management_workspace_lookup_api_management_id" {
  description = "Map of api_management_id values across all api_management_workspace_lookup, keyed the same as var.api_management_workspace_lookup except keys with no api_management_id are omitted"
  value       = { for k, v in data.azurerm_api_management_workspace.api_management_workspace_lookup : k => v.api_management_id if v.api_management_id != null && length(v.api_management_id) > 0 }
}
output "api_management_workspace_lookup_description" {
  description = "Map of description values across all api_management_workspace_lookup, keyed the same as var.api_management_workspace_lookup except keys with no description are omitted"
  value       = { for k, v in data.azurerm_api_management_workspace.api_management_workspace_lookup : k => v.description if v.description != null && length(v.description) > 0 }
}
output "api_management_workspace_lookup_display_name" {
  description = "Map of display_name values across all api_management_workspace_lookup, keyed the same as var.api_management_workspace_lookup except keys with no display_name are omitted"
  value       = { for k, v in data.azurerm_api_management_workspace.api_management_workspace_lookup : k => v.display_name if v.display_name != null && length(v.display_name) > 0 }
}
output "api_management_workspace_lookup_name" {
  description = "Map of name values across all api_management_workspace_lookup, keyed the same as var.api_management_workspace_lookup except keys with no name are omitted"
  value       = { for k, v in data.azurerm_api_management_workspace.api_management_workspace_lookup : k => v.name if v.name != null && length(v.name) > 0 }
}

