variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "logic_apps" {
  description = "Map of Logic App workflows to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-logic-workflow/azurerm v0.1.2 (https://registry.terraform.io/modules/Azure/avm-res-logic-workflow/azurerm/0.1.2) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                               = string
    tags                               = optional(map(string))
    enable_telemetry                   = optional(bool)
    logic_app_definition               = optional(any, null)
    managed_identities                 = optional(any, null)
    role_assignments                   = optional(any, null)
    diagnostic_settings                = optional(any, null)
    lock                               = optional(any, null)
    state                              = optional(string, null)
    resource_group_id                  = string
    access_control                     = optional(any, null)
    customer_managed_key               = optional(any, null)
    integration_service_environment_id = optional(string, null)
    workflow_parameters                = optional(any, null)
    endpoints_configuration            = optional(any, null)
    integration_account_id             = optional(string, null)
  }))
  default = {}
}
