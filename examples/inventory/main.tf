provider "aws" {
  region = "us-west-2"
}

locals {
  config = "${path.module}/../../config"
  org    = yamldecode(file("${local.config}/organization.yaml"))
}

module "accounts" {
  source = "../../modules/aws-organizations"

  prefix   = local.org.prefix
  accounts = yamldecode(file("${local.config}/accounts.yaml"))
  units    = yamldecode(file("${local.config}/organizational-units.yaml"))
}

module "review" {
  source = "../../modules/scps"

  regions = local.org.regions
}

output "preview" {
  value = {
    accounts = module.accounts.account_names
    policies = module.review.documents
  }
}
