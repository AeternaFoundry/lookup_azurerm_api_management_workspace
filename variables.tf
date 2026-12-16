variable "api_management_workspace_lookup" {
  description = <<EOT
Map of api_management_workspace_lookup, attributes below
Required:
    - api_management_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    api_management_id = string
    name              = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_management_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

