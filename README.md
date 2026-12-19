# Azure Resource Group Terraform Module

> This repository is archived. The maintained [vhco-pro Azure resource group module](https://github.com/vhco-pro/terraform-azurerm-resource-group) starts at [v0.1.0](https://github.com/vhco-pro/terraform-azurerm-resource-group/releases/tag/v0.1.0). Existing Git tags and commits remain available here for pinned consumers.


This Terraform module creates an Azure Resource Group with standardized naming conventions, tagging, role assignments, and optional management locks.

## Overview

The module simplifies the creation of Azure Resource Groups by:

- Generating standardized resource group names based on project, region, and environment
- Applying consistent tags for governance and cost tracking
- Supporting Azure AD group-based role assignments (RBAC)
- Providing optional management locks to prevent accidental deletion or modification
- Allowing custom resource group names when needed

## Usage

See the [example.d](./example.d/main.tf) directory for complete usage examples.

## Naming Convention

The module automatically generates resource group names using the following pattern:

```
{project}{region_short}-{environment_short}-rg
```

**Region abbreviations:**
- `northeurope` → `ne`
- `westeurope` → `we`

**Environment abbreviations:**
- `production` → `prd`
- `nonproduction` → `npd`
- `acceptance` → `acc`
- `integration` → `int`
- `development` → `dev`

**Example:** A project named "myapp" in West Europe for development would create: `myappwe-dev-rg`

## Tags

The module automatically applies the following tags to all resource groups:

- `owner`: "Team A"
- `project`: The project name
- `environment`: The environment abbreviation (e.g., "dev", "prd")
- `repo-name`: The repository name
- `repo-path`: The repository path
- `contact`: The project contact email
- `managed-by`: "terraform"

## Management Locks

Management locks can be applied to prevent accidental deletion or modification:

- **CanNotDelete**: Authorized users can read and modify a resource, but cannot delete it
- **ReadOnly**: Authorized users can read a resource, but cannot delete or update it

## Role Assignments

The module supports assigning Azure RBAC roles to Azure AD groups.

See [Azure built-in roles](https://learn.microsoft.com/en-us/azure/role-based-access-control/built-in-roles) for a complete list.

## Prerequisites

- Terraform >= 0.13
- Azure provider configured
- Azure AD provider configured (for role assignments)
- Appropriate permissions to create resource groups and assign roles

## Notes

- The module requires Azure AD groups to exist before assigning roles
- Management locks protect resources from deletion/modification; ensure you understand the implications before applying
- When using `override_generated_name`, ensure the name follows Azure naming conventions

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_azuread"></a> [azuread](#requirement\_azuread) | >= 1.0.0,<2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >=3.0.0,<4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azuread"></a> [azuread](#provider\_azuread) | >= 1.0.0,<2.0.0 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >=3.0.0,<4.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_management_lock.management_lock_resource_group](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/management_lock) | resource |
| [azurerm_resource_group.resource_group](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |
| [azurerm_role_assignment.role_assignment](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/role_assignment) | resource |
| [azuread_group.aad_groups](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/group) | data source |
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_contact"></a> [contact](#input\_contact) | Email of the project's main contact | `string` | `""` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Enter one of the following values: acceptance, development, production, integration | `string` | `"development"` | no |
| <a name="input_location"></a> [location](#input\_location) | The Azure region for the resource group (e.g., 'westeurope', 'northeurope') | `string` | n/a | yes |
| <a name="input_lock"></a> [lock](#input\_lock) | Manages a Management Lock which is scoped to a Resource Group. Lock Level specifies the Level to be used for this Lock. Possible values are CanNotDelete and ReadOnly. Changing this forces a new resource to be created. | <pre>object({<br/>    name       = string<br/>    lock_level = string<br/>    notes      = string<br/>  })</pre> | `null` | no |
| <a name="input_override_generated_name"></a> [override\_generated\_name](#input\_override\_generated\_name) | Overrides the default generated name | `string` | `null` | no |
| <a name="input_project"></a> [project](#input\_project) | Name of the project | `string` | n/a | yes |
| <a name="input_repo_name"></a> [repo\_name](#input\_repo\_name) | The name of the repository the module is called from | `string` | `""` | no |
| <a name="input_repo_path"></a> [repo\_path](#input\_repo\_path) | The path of the repository the module is called from | `string` | `""` | no |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | List of role assignments to apply to the resource group. Each entry specifies an Azure RBAC role and the entra group to assign it to. | <pre>list(object({<br/>    role           = string<br/>    aad_group_name = string<br/>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The ID of the Resource Group. |
| <a name="output_location"></a> [location](#output\_location) | The location of the Resource Group. |
| <a name="output_name"></a> [name](#output\_name) | The name of the Resource Group. |
| <a name="output_resource_group"></a> [resource\_group](#output\_resource\_group) | The Resource Group object name |
| <a name="output_tags"></a> [tags](#output\_tags) | The tags of the Resource Group. |
<!-- END_TF_DOCS -->

