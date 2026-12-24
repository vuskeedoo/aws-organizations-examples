locals {
  dir    = coalesce(var.folder, "${path.module}/../../config/policies")
  spec   = yamldecode(file("${local.dir}/scps.yaml"))
  values = yamldecode(file("${local.dir}/tag-policies.yaml"))

  policies = merge(
    {
      for ou, services in local.spec.targets :
      ou => jsonencode({
        Version = "2012-10-17"
        Statement = concat([
          {
            Sid       = "DenyUnapproved"
            Effect    = "Deny"
            NotAction = [for s in services : "${s}:*"]
            Resource  = "*"
          },
          {
            Sid       = "ApprovedRegions"
            Effect    = "Deny"
            NotAction = local.spec.global_actions
            Resource  = "*"
            Condition = { StringNotEquals = { "aws:RequestedRegion" = var.regions } }
          }
          ], [
          for rule in local.spec.guardrails :
          rule.statement
          if rule.enabled && contains(rule.targets, ou)
        ])
      })
    },
    {
      (local.spec.quarantine) = jsonencode({
        Version = "2012-10-17"
        Statement = [{
          Sid      = "Quarantine"
          Effect   = "Deny"
          Action   = "*"
          Resource = "*"
        }]
      })
    }
  )

  active = { for k, v in var.targets : k => v if var.attach }

  tag_policy = jsonencode({
    tags = {
      for k, v in local.values :
      k => { tag_key = { "@@assign" = k }, tag_value = { "@@assign" = v } }
    }
  })
}

resource "terraform_data" "guard" {
  input = local.policies

  lifecycle {
    precondition {
      condition = (
        length(var.regions) > 0 &&
        alltrue([
          for k, v in local.spec.targets :
          length(v) > 0 && !contains(v, "*") && k != local.spec.quarantine
        ]) &&
        alltrue([
          for k, v in var.targets :
          can(regex("^ou-[a-z0-9]{4,32}-[a-z0-9]{8,32}$", v)) && contains(keys(local.policies), k)
        ]) &&
        length(distinct(values(var.targets))) == length(var.targets)
      )
      error_message = "Verify allowlists, regions and distinct OU IDs. Roots are prohibited."
    }
  }
}

resource "aws_organizations_policy" "scp" {
  for_each = local.active

  name    = "baseline-${each.key}"
  type    = "SERVICE_CONTROL_POLICY"
  content = local.policies[each.key]
  tags    = var.tags

  depends_on = [terraform_data.guard]
}

resource "aws_organizations_policy" "tags" {
  count = length(local.active) > 0 ? 1 : 0

  name    = "canonical-tags"
  type    = "TAG_POLICY"
  content = local.tag_policy
  tags    = var.tags
}

resource "aws_organizations_policy_attachment" "scp" {
  for_each = local.active

  policy_id = aws_organizations_policy.scp[each.key].id
  target_id = each.value
}

resource "aws_organizations_policy_attachment" "tags" {
  for_each = local.active

  policy_id = aws_organizations_policy.tags[0].id
  target_id = each.value
}
