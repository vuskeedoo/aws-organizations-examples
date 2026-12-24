resource "aws_iam_role" "pipeline" {
  name                 = var.name
  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Federated = var.provider_arn }
      Action    = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = var.subject
        }
      }
    }]
  })

  tags = var.tags

  lifecycle {
    precondition {
      condition = (
        contains(["dev", "stage", "prod"], var.environment) &&
        startswith(var.subject, "repo:") &&
        endswith(var.subject, ":environment:${var.environment}") &&
        !can(regex("[*?]", var.subject)) &&
        can(regex("^arn:aws:iam::[0-9]{12}:oidc-provider/token[.]actions[.]githubusercontent[.]com$", var.provider_arn))
      )
      error_message = "Trust only one GitHub repository and its protected environment."
    }
  }
}

resource "aws_iam_role_policy_attachment" "delivery" {
  for_each = var.policy_arns

  role       = aws_iam_role.pipeline.name
  policy_arn = each.value
}
