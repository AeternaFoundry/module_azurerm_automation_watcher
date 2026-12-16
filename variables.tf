variable "automation_watchers" {
  description = <<EOT
Map of automation_watchers, attributes below
Required:
    - automation_account_id
    - execution_frequency_in_seconds
    - location
    - name
    - script_name
    - script_run_on
Optional:
    - description
    - etag
    - script_parameters
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    automation_account_id          = string
    execution_frequency_in_seconds = number
    location                       = string
    name                           = string
    script_name                    = string
    script_run_on                  = string
    description                    = optional(string)
    etag                           = optional(string)
    script_parameters              = optional(map(string))
    tags                           = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        can(regex("^(/[^/]+/[^/]+)+$", v.automation_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        v.etag == null || (length(v.etag) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        v.execution_frequency_in_seconds >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        length(v.script_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        length(v.script_run_on) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_watchers : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

