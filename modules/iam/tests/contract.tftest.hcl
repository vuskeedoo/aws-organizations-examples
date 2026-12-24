mock_provider "aws" {}

run "role_only" {
  command = plan

  variables {
    name             = "reader"
    trusted_role_arn = "arn:aws:iam::111122223333:role/export"
    actions          = ["s3:GetObject"]
    resources        = ["arn:aws:s3:::example/cur/*"]
  }

  assert {
    condition     = length(aws_iam_user.legacy) == 0
    error_message = "User should be optional"
  }
}
