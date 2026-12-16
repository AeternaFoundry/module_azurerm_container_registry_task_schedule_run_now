variable "container_registry_task_schedule_run_nows" {
  description = <<EOT
Map of container_registry_task_schedule_run_nows, attributes below
Required:
    - container_registry_task_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    container_registry_task_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_registry_task_schedule_run_nows : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_registry_task_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

