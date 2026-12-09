variable "iothub_consumer_groups" {
  description = <<EOT
Map of iothub_consumer_groups, attributes below
Required:
    - eventhub_endpoint_name
    - iothub_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    eventhub_endpoint_name = string
    iothub_name            = string
    name                   = string
    resource_group_name    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        can(regex("^[0-9a-zA-Z-._]{1,}$", v.name))
      )
    ])
    error_message = "[from validate.IoTHubConsumerGroupName: must match ^[0-9a-zA-Z-._]{1,}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        can(regex("^[0-9a-zA-Z-]{1,}$", v.iothub_name))
      )
    ])
    error_message = "[from validate.IoTHubName: must match ^[0-9a-zA-Z-]{1,}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.iothub_consumer_groups : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

