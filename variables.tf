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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

