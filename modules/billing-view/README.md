# Billing View

Create a filtered billing view in the payer account in us-east-1. AWS RAM organization sharing must already be enabled. Use the view ARN in read policies and test recipient access before rollout.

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
| [aws_billing_view.subset](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/billing_view) | resource |
| [aws_ram_principal_association.team](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ram_principal_association) | resource |
| [aws_ram_resource_association.view](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ram_resource_association) | resource |
| [aws_ram_resource_share.internal](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ram_resource_share) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_accounts"></a> [accounts](#input\_accounts) | Included linked account IDs | `list(string)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Stable resource identifier | `string` | n/a | yes |
| <a name="input_recipient"></a> [recipient](#input\_recipient) | Member account receiving the view | `string` | n/a | yes |
| <a name="input_source_arn"></a> [source\_arn](#input\_source\_arn) | Primary billing view ARN | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_view_arn"></a> [view\_arn](#output\_view\_arn) | View arn |
<!-- END_TF_DOCS -->
