variable "instance_arn" {
  type = string
}

variable "group_ids" {
  type = map(string)
}

provider "aws" {
  region = "us-west-2"
}

locals {
  config    = "${path.module}/../../config"
  org       = yamldecode(file("${local.config}/organization.yaml"))
  inventory = yamldecode(file("${local.config}/accounts.yaml"))
}

module "access" {
  source = "../../modules/identity-center"

  instance_arn  = var.instance_arn
  group_ids     = var.group_ids
  management_id = local.inventory[local.org.management].id
  members       = { for k, a in local.inventory : "${local.org.prefix}-${k}" => a if a.ou != null }
}

output "assignments" {
  value = module.access.assignments
}
