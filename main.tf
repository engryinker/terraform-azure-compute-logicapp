data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "logic_app" {
  source   = "Azure/avm-res-logic-workflow/azurerm"
  version  = "0.1.2"
  for_each = var.logic_apps

  name                               = local.logic_apps_names[each.key]
  location                           = var.location
  resource_group_name                = var.resource_group_name
  tags                               = local.logic_apps_tags[each.key]
  enable_telemetry                   = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  logic_app_definition               = each.value.logic_app_definition
  managed_identities                 = each.value.managed_identities
  role_assignments                   = each.value.role_assignments
  diagnostic_settings                = each.value.diagnostic_settings
  lock                               = each.value.lock
  state                              = each.value.state
  resource_group_id                  = each.value.resource_group_id
  access_control                     = each.value.access_control
  customer_managed_key               = each.value.customer_managed_key
  integration_service_environment_id = each.value.integration_service_environment_id
  workflow_parameters                = each.value.workflow_parameters
  endpoints_configuration            = each.value.endpoints_configuration
  integration_account_id             = each.value.integration_account_id
}
