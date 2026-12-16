variable "storage_mover_target_endpoints" {
  description = <<EOT
Map of storage_mover_target_endpoints, attributes below
Required:
    - name
    - storage_account_id
    - storage_container_name
    - storage_mover_id
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                   = string
    storage_account_id     = string
    storage_container_name = string
    storage_mover_id       = string
    description            = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_target_endpoints : (
        can(regex("^[0-9a-zA-Z][-_0-9a-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "The name must be between 1 and 64 characters in length, begin with a letter or number, and may contain letters, numbers, dashes and underscore."
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_target_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_mover_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_target_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_target_endpoints : (
        (can(regex("^\\$root$|^\\$web$|^[0-9a-z-]+$", v.storage_container_name))) && (length(v.storage_container_name) >= 3 && length(v.storage_container_name) <= 63) && (!can(regex("^-", v.storage_container_name)))
      )
    ])
    error_message = "all of: only lowercase alphanumeric characters and hyphens allowed; must be between 3 and 63 characters; cannot begin with a hyphen"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_target_endpoints : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

