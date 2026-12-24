locals {
  folder      = coalesce(var.config_dir, "${path.module}/../../config/identity-center")
  permissions = yamldecode(file("${local.folder}/permission-sets.yaml"))
  groups      = yamldecode(file("${local.folder}/assignments.yaml"))

  requests = flatten([
    for group, sets in local.groups : [
      for name, scope in sets : {
        group      = group
        permission = name
        accounts   = try(scope.accounts, [])
        ous        = try(scope.organizational_units, [])
        all        = try(scope.all_member_accounts, false)
      }
    ]
  ])

  bindings = flatten([
    for r in local.requests : [
      for key, account in var.members : {
        key        = "${r.group}/${r.permission}/${key}"
        group      = r.group
        permission = r.permission
        account_id = account.id
      }
      if r.all || contains(r.accounts, key) || contains(r.ous, account.ou)
    ]
  ])
}

resource "terraform_data" "guard" {
  input = keys(var.members)

  lifecycle {
    precondition {
      condition = (
        alltrue([for a in var.members : a.ou != null && a.id != var.management_id]) &&
        alltrue([
          for r in local.requests :
          contains(keys(var.group_ids), r.group) &&
          contains(keys(local.permissions), r.permission) &&
          alltrue([for k in r.accounts : contains(keys(var.members), k)]) &&
          alltrue([for k in r.ous : contains([for a in var.members : a.ou], k)])
        ])
      )
      error_message = "Unknown target, group, permission set or management account assignment."
    }
  }
}

resource "aws_ssoadmin_permission_set" "this" {
  for_each = local.permissions

  name             = each.key
  instance_arn     = var.instance_arn
  session_duration = each.value.duration
  tags             = var.tags
}

resource "aws_ssoadmin_permission_set_inline_policy" "policy" {
  for_each = local.permissions

  instance_arn       = var.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.this[each.key].arn

  inline_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = each.value.actions
      Resource = try(each.value.resources, ["*"])
    }]
  })
}

resource "aws_ssoadmin_account_assignment" "binding" {
  for_each = { for b in local.bindings : b.key => b }

  instance_arn       = var.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.this[each.value.permission].arn
  principal_type     = "GROUP"
  principal_id       = var.group_ids[each.value.group]
  target_type        = "AWS_ACCOUNT"
  target_id          = each.value.account_id

  depends_on = [terraform_data.guard, aws_ssoadmin_permission_set_inline_policy.policy]
}
