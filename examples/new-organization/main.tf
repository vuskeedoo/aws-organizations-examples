provider "aws" { region = "us-west-2" }
variable "account_emails" {
  description = "Real unique account addresses supplied privately"
  type        = map(string)
}
module "organization" {
  source              = "../../modules/aws-organizations"
  accounts            = yamldecode(file("${path.module}/../../config/accounts.yaml"))
  units               = yamldecode(file("${path.module}/../../config/organizational-units.yaml"))
  create_organization = true
  manage_units        = true
  create_members      = true
  emails              = var.account_emails
}
resource "aws_organizations_delegated_administrator" "identity" {
  account_id        = module.organization.member_ids["sec-identity"]
  service_principal = "sso.amazonaws.com"
}
output "member_ids" { value = module.organization.member_ids }
