# Service control policies

Render per-OU deny ceilings, regional restrictions, a tag policy and quarantine. Attachments are opt-in. Retain FullAWSAccess with this explicit Deny design. Review dependencies in a disposable OU first. Never use quarantine on the root.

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
| [aws_organizations_policy.scp](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_policy) | resource |
| [aws_organizations_policy.tags](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_policy) | resource |
| [aws_organizations_policy_attachment.scp](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_policy_attachment) | resource |
| [aws_organizations_policy_attachment.tags](https://registry.terraform.io/providers/hashicorp/aws/6.45.0/docs/resources/organizations_policy_attachment) | resource |
| [terraform_data.guard](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/resources/data) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_attach"></a> [attach](#input\_attach) | Attach reviewed policies to supplied OUs | `bool` | `false` | no |
| <a name="input_folder"></a> [folder](#input\_folder) | Policy folder | `string` | `null` | no |
| <a name="input_regions"></a> [regions](#input\_regions) | Permitted Regions | `list(string)` | <pre>[<br/>  "us-west-2",<br/>  "us-east-1"<br/>]</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Additional resource tags | `map(string)` | `{}` | no |
| <a name="input_targets"></a> [targets](#input\_targets) | OU name to verified ID, empty renders policies only | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_documents"></a> [documents](#output\_documents) | Documents |
| <a name="output_tag_policy"></a> [tag\_policy](#output\_tag\_policy) | Tag policy |
<!-- END_TF_DOCS -->
