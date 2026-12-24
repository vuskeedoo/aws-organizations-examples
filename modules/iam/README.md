# IAM

Use IAM roles for automation and cross-account access. The optional legacy user receives no password or access key. Restrict the trusted principal to the exact role and supply explicit actions and resource ARNs.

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

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_role) | resource |
| [aws_iam_role_policy.bound](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_role_policy) | resource |
| [aws_iam_user.legacy](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_user) | resource |
| [aws_iam_user_policy.legacy](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_user_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_actions"></a> [actions](#input\_actions) | Explicit actions | `list(string)` | n/a | yes |
| <a name="input_legacy_user"></a> [legacy\_user](#input\_legacy\_user) | Documented migration exception only | `bool` | `false` | no |
| <a name="input_name"></a> [name](#input\_name) | Stable resource identifier | `string` | n/a | yes |
| <a name="input_resources"></a> [resources](#input\_resources) | Resource ARNs | `list(string)` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |
| <a name="input_trusted_role_arn"></a> [trusted\_role\_arn](#input\_trusted\_role\_arn) | Trusted role in source account | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_role_arn"></a> [role\_arn](#output\_role\_arn) | Role arn |
<!-- END_TF_DOCS -->
