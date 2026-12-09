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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

