resource "aws_iam_role" "this" {
  name = var.name
  tags = var.tags

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { AWS = var.trusted_role_arn }
    }]
  })

  lifecycle {
    precondition {
      condition = (
        can(regex("^arn:aws:iam::[0-9]{12}:role/[^*]+$", var.trusted_role_arn)) &&
        length(var.actions) > 0 &&
        alltrue([for action in var.actions : !strcontains(action, "*")]) &&
        length(var.resources) > 0 &&
        !contains(var.resources, "*")
      )
      error_message = "Use a named trusted role, explicit actions and bounded resources."
    }
  }
}

locals {
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = var.actions
      Resource = var.resources
    }]
  })
}

resource "aws_iam_role_policy" "bound" {
  role   = aws_iam_role.this.name
  policy = local.policy
}

resource "aws_iam_user" "legacy" {
  count = var.legacy_user ? 1 : 0

  name = "${var.name}-legacy"
  tags = var.tags
}

resource "aws_iam_user_policy" "legacy" {
  count = var.legacy_user ? 1 : 0

  user   = aws_iam_user.legacy[0].name
  policy = local.policy
}
