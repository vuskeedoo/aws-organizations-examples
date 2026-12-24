locals {
  folder     = coalesce(var.folder, "${path.module}/../../config")
  budgets    = yamldecode(file("${local.folder}/billing/budgets.yaml"))
  categories = yamldecode(file("${local.folder}/billing/cost-categories.yaml"))
  keys       = yamldecode(file("${local.folder}/tags/defaults.yaml")).cost_allocation_tags
}
resource "aws_ce_cost_allocation_tag" "active" {
  for_each = var.enable_tags ? toset(local.keys) : toset([])
  tag_key  = each.value
  status   = "Active"
}
resource "aws_budgets_budget" "member" {
  for_each     = local.budgets
  name         = "monthly-${each.key}"
  budget_type  = "COST"
  limit_amount = tostring(each.value.usd)
  limit_unit   = "USD"
  time_unit    = "MONTHLY"
  cost_filter {
    name   = "LinkedAccount"
    values = [each.value.account]
  }
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.email]
  }
  tags = var.tags
}
resource "aws_ce_cost_category" "team" {
  name          = "Team"
  rule_version  = "CostCategoryExpression.v1"
  default_value = "Unallocated"
  dynamic "rule" {
    for_each = local.categories
    content {
      value = rule.key
      rule {
        dimension {
          key    = "LINKED_ACCOUNT"
          values = rule.value
        }
      }
    }
  }
  tags = var.tags
}
resource "aws_ce_anomaly_monitor" "service" {
  count             = var.create_monitor ? 1 : 0
  name              = "service-spend"
  monitor_type      = "DIMENSIONAL"
  monitor_dimension = "SERVICE"
  tags              = var.tags
}
resource "aws_ce_anomaly_subscription" "digest" {
  count            = var.create_monitor || var.monitor_arn != null ? 1 : 0
  name             = "daily-anomalies"
  frequency        = "DAILY"
  monitor_arn_list = [var.create_monitor ? aws_ce_anomaly_monitor.service[0].arn : var.monitor_arn]
  subscriber {
    type    = "EMAIL"
    address = var.email
  }
  threshold_expression {
    dimension {
      key           = "ANOMALY_TOTAL_IMPACT_ABSOLUTE"
      match_options = ["GREATER_THAN_OR_EQUAL"]
      values        = ["100"]
    }
  }
  tags = var.tags
}
resource "aws_cur_report_definition" "cost" {
  count                      = var.export_bucket == null ? 0 : 1
  report_name                = "usage_by_resource"
  time_unit                  = "DAILY"
  format                     = "Parquet"
  compression                = "Parquet"
  additional_schema_elements = ["RESOURCES"]
  additional_artifacts       = ["ATHENA"]
  s3_bucket                  = var.export_bucket
  s3_prefix                  = "cost"
  s3_region                  = "us-east-1"
  refresh_closed_reports     = true
  report_versioning          = "OVERWRITE_REPORT"
}
