# Cost Management

Consolidated billing belongs to Organizations. Run this stack in the payer account in us-east-1. Activate tags only after they exist. Reuse any existing service monitor. Export uses a pre-authorized private bucket. Check budget email and Cost Explorer access before deployment.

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
| [aws_budgets_budget.member](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/budgets_budget) | resource |
| [aws_ce_anomaly_monitor.service](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ce_anomaly_monitor) | resource |
| [aws_ce_anomaly_subscription.digest](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ce_anomaly_subscription) | resource |
| [aws_ce_cost_allocation_tag.active](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ce_cost_allocation_tag) | resource |
| [aws_ce_cost_category.team](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/ce_cost_category) | resource |
| [aws_cur_report_definition.cost](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/cur_report_definition) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_create_monitor"></a> [create\_monitor](#input\_create\_monitor) | Create the service monitor only when absent | `bool` | `false` | no |
| <a name="input_email"></a> [email](#input\_email) | Budget and anomaly alert subscriber | `string` | n/a | yes |
| <a name="input_enable_tags"></a> [enable\_tags](#input\_enable\_tags) | Activate previously observed tag keys | `bool` | `false` | no |
| <a name="input_export_bucket"></a> [export\_bucket](#input\_export\_bucket) | Existing CUR destination authorized for billingreports.amazonaws.com in us-east-1 | `string` | `null` | no |
| <a name="input_folder"></a> [folder](#input\_folder) | Root configuration path | `string` | `null` | no |
| <a name="input_monitor_arn"></a> [monitor\_arn](#input\_monitor\_arn) | Use the existing service monitor | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_budget_names"></a> [budget\_names](#output\_budget\_names) | Budget names |
<!-- END_TF_DOCS -->
