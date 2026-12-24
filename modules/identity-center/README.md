# IAM Identity Center

Resolve group assignments to member accounts using YAML. Existing external groups stay authoritative. Scope selectors are a union and OU selectors target direct children. Use explicit role access entries for Kubernetes RBAC. Review the expansion before onboarding accounts.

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
| [aws_ssoadmin_account_assignment.binding](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ssoadmin_account_assignment) | resource |
| [aws_ssoadmin_permission_set.this](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ssoadmin_permission_set) | resource |
| [aws_ssoadmin_permission_set_inline_policy.policy](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ssoadmin_permission_set_inline_policy) | resource |
| [terraform_data.guard](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/resources/data) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_config_dir"></a> [config\_dir](#input\_config\_dir) | Group mapping folder | `string` | `null` | no |
| <a name="input_group_ids"></a> [group\_ids](#input\_group\_ids) | Group key to identity store ID | `map(string)` | n/a | yes |
| <a name="input_instance_arn"></a> [instance\_arn](#input\_instance\_arn) | Identity Center instance ARN | `string` | n/a | yes |
| <a name="input_management_id"></a> [management\_id](#input\_management\_id) | Forbidden management account ID | `string` | `"111111111111"` | no |
| <a name="input_members"></a> [members](#input\_members) | Member account name to ID and leaf OU, excluding management | `map(object({ id = string, ou = string }))` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_assignments"></a> [assignments](#output\_assignments) | Assignments |
<!-- END_TF_DOCS -->
