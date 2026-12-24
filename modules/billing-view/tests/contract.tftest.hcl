mock_provider "aws" {}

run "limited" {
  command = plan

  variables {
    name       = "Platform"
    accounts   = ["111111181118", "111111191119"]
    recipient  = "111111151115"
    source_arn = "arn:aws:billing::111111111111:billingview/primary"
  }

  assert {
    condition     = !aws_ram_resource_share.internal.allow_external_principals
    error_message = "External shares not permitted"
  }
}
