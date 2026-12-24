mock_provider "aws" {}

run "permissions" {
  command = plan

  variables {
    instance_arn = "arn:aws:sso:::instance/ssoins-1111222233334444"

    members = {
      "company-sec-audit"             = { "id" = "111111121112", "ou" = "Security" }
      "company-sec-log-archive"       = { "id" = "111111131113", "ou" = "Security" }
      "company-sec-identity"          = { "id" = "111111141114", "ou" = "Security" }
      "company-infra-shared-services" = { "id" = "111111151115", "ou" = "Infrastructure" }
      "company-infra-networking"      = { "id" = "111111161116", "ou" = "Infrastructure" }
      "company-infra-devops"          = { "id" = "111111171117", "ou" = "Infrastructure" }
      "company-platform-dev"          = { "id" = "111111181118", "ou" = "NonProd" }
      "company-platform-stage"        = { "id" = "111111191119", "ou" = "NonProd" }
      "company-analytics-dev"         = { "id" = "111111201120", "ou" = "NonProd" }
      "company-platform-prod"         = { "id" = "111111211121", "ou" = "Prod" }
      "company-analytics-prod"        = { "id" = "111111221122", "ou" = "Prod" }
      "company-platform-sandbox"      = { "id" = "111111231123", "ou" = "Sandbox" }
    }

    group_ids = {
      "platform-engineers"  = "11111111-1111-1111-1111-111111111111"
      "analytics-engineers" = "11111111-1111-1111-1111-111111111112"
      "security-auditors"   = "11111111-1111-1111-1111-111111111113"
      "devops-engineers"    = "11111111-1111-1111-1111-111111111114"
      "finance"             = "11111111-1111-1111-1111-111111111115"
      "contractors"         = "11111111-1111-1111-1111-111111111116"
    }
  }

  assert {
    condition     = length([for k in output.assignments : k if startswith(k, "security-auditors/")]) == 12
    error_message = "All members must be auditable"
  }

  assert {
    condition     = !contains(output.assignments, "platform-engineers/developer/company-platform-prod")
    error_message = "No developer grants in prod"
  }
}

run "management_excluded" {
  command = plan

  variables {
    instance_arn = "arn:aws:sso:::instance/ssoins-1111222233334444"

    members = {
      "company-sec-audit"             = { "id" = "111111121112", "ou" = "Security" }
      "company-sec-log-archive"       = { "id" = "111111131113", "ou" = "Security" }
      "company-sec-identity"          = { "id" = "111111141114", "ou" = "Security" }
      "company-infra-shared-services" = { "id" = "111111151115", "ou" = "Infrastructure" }
      "company-infra-networking"      = { "id" = "111111161116", "ou" = "Infrastructure" }
      "company-infra-devops"          = { "id" = "111111171117", "ou" = "Infrastructure" }
      "company-platform-dev"          = { "id" = "111111181118", "ou" = "NonProd" }
      "company-platform-stage"        = { "id" = "111111191119", "ou" = "NonProd" }
      "company-analytics-dev"         = { "id" = "111111201120", "ou" = "NonProd" }
      "company-platform-prod"         = { "id" = "111111211121", "ou" = "Prod" }
      "company-analytics-prod"        = { "id" = "111111221122", "ou" = "Prod" }
      "company-platform-sandbox"      = { "id" = "111111231123", "ou" = "Sandbox" }
    }

    group_ids = {
      "platform-engineers"  = "11111111-1111-1111-1111-111111111111"
      "analytics-engineers" = "11111111-1111-1111-1111-111111111112"
      "security-auditors"   = "11111111-1111-1111-1111-111111111113"
      "devops-engineers"    = "11111111-1111-1111-1111-111111111114"
      "finance"             = "11111111-1111-1111-1111-111111111115"
      "contractors"         = "11111111-1111-1111-1111-111111111116"
    }

    management_id = "111111121112"
  }

  expect_failures = [terraform_data.guard]
}
