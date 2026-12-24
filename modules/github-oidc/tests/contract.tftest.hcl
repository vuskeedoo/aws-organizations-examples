mock_provider "aws" {}

run "exact_subject" {
  command = plan

  variables {
    name         = "company-platform-dev-delivery"
    environment  = "dev"
    subject      = "repo:example/platform:environment:dev"
    provider_arn = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"
    policy_arns  = ["arn:aws:iam::111122223333:policy/delivery"]
  }

  assert {
    condition     = jsondecode(aws_iam_role.pipeline.assume_role_policy).Statement[0].Condition.StringEquals["token.actions.githubusercontent.com:aud"] == "sts.amazonaws.com"
    error_message = "Invalid audience"
  }
}

run "no_wildcard" {
  command = plan

  variables {
    name         = "company-platform-dev-delivery"
    environment  = "dev"
    subject      = "repo:example/*:environment:dev"
    provider_arn = "arn:aws:iam::111122223333:oidc-provider/token.actions.githubusercontent.com"
    policy_arns  = ["arn:aws:iam::111122223333:policy/delivery"]
  }

  expect_failures = [aws_iam_role.pipeline]
}
