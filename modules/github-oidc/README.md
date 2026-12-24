# GitHub OIDC

Trust an exact GitHub environment subject. Obtain the real subject format before deployment, including immutable owner and repository IDs when enabled. Limit the environment to main. Attach pre-reviewed customer-managed policies for just the selected account, state prefix and workload.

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
| [aws_iam_role.pipeline](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.delivery](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/iam_role_policy_attachment) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environment"></a> [environment](#input\_environment) | One GitHub Environment | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Stable resource identifier | `string` | n/a | yes |
| <a name="input_policy_arns"></a> [policy\_arns](#input\_policy\_arns) | Reviewed deployment policy ARNs | `set(string)` | `[]` | no |
| <a name="input_provider_arn"></a> [provider\_arn](#input\_provider\_arn) | Existing GitHub IAM OIDC provider ARN | `string` | n/a | yes |
| <a name="input_subject"></a> [subject](#input\_subject) | Exact repository and environment sub value | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_role_arn"></a> [role\_arn](#output\_role\_arn) | Role arn |
<!-- END_TF_DOCS -->
