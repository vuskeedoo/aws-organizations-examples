data "aws_organizations_organization" "current" {
  count = var.create_organization ? 0 : 1
}

resource "aws_organizations_organization" "this" {
  count = var.create_organization ? 1 : 0

  feature_set                   = "ALL"
  enabled_policy_types          = ["SERVICE_CONTROL_POLICY", "TAG_POLICY"]
  aws_service_access_principals = ["sso.amazonaws.com", "cloudtrail.amazonaws.com"]

  lifecycle {
    prevent_destroy = true
  }
}

locals {
  root = (
    var.create_organization
    ? aws_organizations_organization.this[0].roots[0].id
    : data.aws_organizations_organization.current[0].roots[0].id
  )

  members = { for k, v in var.accounts : k => v if v.ou != null }
  names   = { for k, v in var.accounts : k => "${var.prefix}-${k}" }

  units = merge(
    var.existing_ou_ids,
    { for k, v in aws_organizations_organizational_unit.top : k => v.id },
    { for k, v in aws_organizations_organizational_unit.nested : k => v.id }
  )
}

resource "terraform_data" "guard" {
  input = local.names

  lifecycle {
    precondition {
      condition = (
        length(distinct([for v in var.accounts : v.id if v.id != null])) == length([for v in var.accounts : v.id if v.id != null]) &&
        length(var.accounts) - length(local.members) == 1 &&
        alltrue([for v in local.members : contains(keys(var.units), v.ou)])
      )
      error_message = "Account IDs must be unique with exactly one management account and valid OU keys."
    }

    precondition {
      condition = (
        !var.create_members ||
        (
          length(distinct(values(var.emails))) == length(local.members) &&
          alltrue([for k in keys(local.members) : can(regex("^[^@ ]+@[^@ ]+$", var.emails[k]))])
        )
      )
      error_message = "Each new member requires a different account email."
    }
  }
}

resource "aws_organizations_organizational_unit" "top" {
  for_each = { for k, v in var.units : k => v if v == null && var.manage_units }

  name      = each.key
  parent_id = local.root
  tags      = var.tags
}

resource "aws_organizations_organizational_unit" "nested" {
  for_each = { for k, v in var.units : k => v if v != null && var.manage_units }

  name      = each.key
  parent_id = aws_organizations_organizational_unit.top[each.value].id
  tags      = var.tags
}

resource "aws_organizations_account" "member" {
  for_each = var.create_members ? local.members : {}

  name                       = local.names[each.key]
  email                      = var.emails[each.key]
  parent_id                  = local.units[each.value.ou]
  close_on_deletion          = false
  iam_user_access_to_billing = "DENY"
  tags                       = var.tags

  depends_on = [terraform_data.guard]

  lifecycle {
    prevent_destroy = true
  }
}
