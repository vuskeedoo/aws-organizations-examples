# AWS Organizations

Adopt an existing root in inventory mode or explicitly create an all-features organization. OU and account provisioning have separate switches. Existing objects stay external unless imported. Account removal is blocked.

From this directory run `terraform init -backend=false`, then `terraform test`. The tests check configuration with simulated inputs. See [examples](../../examples) for usage.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11, < 2.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | = 6.45.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.45.0 |
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_organizations_account.member](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_account) | resource |
| [aws_organizations_organization.this](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_organization) | resource |
| [aws_organizations_organizational_unit.nested](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_organizational_unit) | resource |
| [aws_organizations_organizational_unit.top](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_organizational_unit) | resource |
| [terraform_data.guard](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/resources/data) | resource |
| [aws_organizations_organization.current](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/data-sources/organizations_organization) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_accounts"></a> [accounts](#input\_accounts) | Stable key to account ID and parent OU | `map(object({ id = string, ou = string }))` | n/a | yes |
| <a name="input_create_members"></a> [create\_members](#input\_create\_members) | Provision member accounts using supplied unique email addresses | `bool` | `false` | no |
| <a name="input_create_organization"></a> [create\_organization](#input\_create\_organization) | For a standalone management account only | `bool` | `false` | no |
| <a name="input_emails"></a> [emails](#input\_emails) | Unique member account addresses by key | `map(string)` | `{}` | no |
| <a name="input_existing_ou_ids"></a> [existing\_ou\_ids](#input\_existing\_ou\_ids) | Existing OU IDs if provisioned outside this stack | `map(string)` | `{}` | no |
| <a name="input_manage_units"></a> [manage\_units](#input\_manage\_units) | Provision OU tree or import before applying | `bool` | `false` | no |
| <a name="input_prefix"></a> [prefix](#input\_prefix) | Account name prefix | `string` | `"company"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |
| <a name="input_units"></a> [units](#input\_units) | OU key to nullable parent key | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_account_names"></a> [account\_names](#output\_account\_names) | Account names |
| <a name="output_member_ids"></a> [member\_ids](#output\_member\_ids) | Member ids |
| <a name="output_ou_ids"></a> [ou\_ids](#output\_ou\_ids) | Ou ids |
| <a name="output_root_id"></a> [root\_id](#output\_root\_id) | Root id |
<!-- END_TF_DOCS -->
