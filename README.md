# terraform-azure-compute-logicapp

Org-standard Terraform wrapper for: **Logic App workflows**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "compute-logicapp" {
  source = "git::https://github.com/engryinker/terraform-azure-compute-logicapp.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  logic_apps = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `logic_apps` (Logic App workflows)

Wraps [Azure/avm-res-logic-workflow/azurerm](https://registry.terraform.io/modules/Azure/avm-res-logic-workflow/azurerm/0.1.2) v0.1.2.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `logic_app_definition` | `any` | no |  |
| `managed_identities` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `diagnostic_settings` | `any` | no |  |
| `lock` | `any` | no |  |
| `state` | `string` | no |  |
| `resource_group_id` | `string` | yes |  |
| `access_control` | `any` | no |  |
| `customer_managed_key` | `any` | no |  |
| `integration_service_environment_id` | `string` | no |  |
| `workflow_parameters` | `any` | no |  |
| `endpoints_configuration` | `any` | no |  |
| `integration_account_id` | `string` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `logic_apps` -- map (same keys as the input) of every output from each created Logic App workflows.
