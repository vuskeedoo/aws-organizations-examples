mock_provider "aws" {}

run "budget_scope" {
  command = plan

  variables {
    email          = "owner@example.com"
    create_monitor = true
    export_bucket  = "example-cur-payer"
  }

  assert {
    condition     = length(output.budget_names) == 3 && length(aws_ce_cost_allocation_tag.active) == 0
    error_message = "Wrong budget scope"
  }
}
