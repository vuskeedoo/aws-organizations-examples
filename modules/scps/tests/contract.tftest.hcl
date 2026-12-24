mock_provider "aws" {}

run "deny_default" {
  command = plan

  assert {
    condition     = !contains(jsondecode(output.documents["Workloads"]).Statement[0].NotAction, "bedrock:*")
    error_message = "Unexpected service"
  }

  assert {
    condition = (
      jsondecode(output.documents["Suspended"]).Statement[0].Action == "*" &&
      length(aws_organizations_policy.scp) == 0
    )
    error_message = "Unsafe quarantine"
  }
}

run "reject_root" {
  command = plan

  variables {
    targets = { "Suspended" = "r-ab12" }
  }

  expect_failures = [terraform_data.guard]
}

run "pilot" {
  command = plan

  variables {
    attach  = true
    targets = { "Sandbox" = "ou-ab12-abcdefgh" }
  }

  assert {
    condition     = length(aws_organizations_policy_attachment.scp) == 1
    error_message = "Incorrect scope"
  }
}
