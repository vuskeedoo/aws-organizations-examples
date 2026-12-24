mock_provider "aws" {
  mock_data "aws_organizations_organization" {
    defaults = { roots = [{ id = "r-ab12" }] }
  }
}

run "inventory" {
  command = plan

  variables {
    accounts = {
      "mgmt-billing"          = { "id" = "111111111111", "ou" = null }
      "sec-audit"             = { "id" = "111111121112", "ou" = "Security" }
      "sec-log-archive"       = { "id" = "111111131113", "ou" = "Security" }
      "sec-identity"          = { "id" = "111111141114", "ou" = "Security" }
      "infra-shared-services" = { "id" = "111111151115", "ou" = "Infrastructure" }
      "infra-networking"      = { "id" = "111111161116", "ou" = "Infrastructure" }
      "infra-devops"          = { "id" = "111111171117", "ou" = "Infrastructure" }
      "platform-dev"          = { "id" = "111111181118", "ou" = "NonProd" }
      "platform-stage"        = { "id" = "111111191119", "ou" = "NonProd" }
      "analytics-dev"         = { "id" = "111111201120", "ou" = "NonProd" }
      "platform-prod"         = { "id" = "111111211121", "ou" = "Prod" }
      "analytics-prod"        = { "id" = "111111221122", "ou" = "Prod" }
      "platform-sandbox"      = { "id" = "111111231123", "ou" = "Sandbox" }
    }

    units = {
      "Security"       = null
      "Infrastructure" = null
      "Workloads"      = null
      "NonProd"        = "Workloads"
      "Prod"           = "Workloads"
      "Sandbox"        = null
      "Suspended"      = null
    }
  }

  assert {
    condition     = length(output.member_ids) == 12 && length(aws_organizations_account.member) == 0
    error_message = "Inventory must stay passive"
  }

  assert {
    condition     = output.account_names["platform-stage"] == "company-platform-stage"
    error_message = "Incorrect name"
  }
}

run "duplicates" {
  command = plan

  variables {
    accounts = {
      "a" = { "id" = "111111111111", "ou" = null }
      "b" = { "id" = "111111111111", "ou" = null }
    }

    units = {
      "Security"       = null
      "Infrastructure" = null
      "Workloads"      = null
      "NonProd"        = "Workloads"
      "Prod"           = "Workloads"
      "Sandbox"        = null
      "Suspended"      = null
    }
  }

  expect_failures = [terraform_data.guard]
}

run "fresh" {
  command = plan

  variables {
    create_organization = true
    manage_units        = true
    create_members      = true

    accounts = {
      "mgmt-billing"          = { "id" = "111111111111", "ou" = null }
      "sec-audit"             = { "id" = "111111121112", "ou" = "Security" }
      "sec-log-archive"       = { "id" = "111111131113", "ou" = "Security" }
      "sec-identity"          = { "id" = "111111141114", "ou" = "Security" }
      "infra-shared-services" = { "id" = "111111151115", "ou" = "Infrastructure" }
      "infra-networking"      = { "id" = "111111161116", "ou" = "Infrastructure" }
      "infra-devops"          = { "id" = "111111171117", "ou" = "Infrastructure" }
      "platform-dev"          = { "id" = "111111181118", "ou" = "NonProd" }
      "platform-stage"        = { "id" = "111111191119", "ou" = "NonProd" }
      "analytics-dev"         = { "id" = "111111201120", "ou" = "NonProd" }
      "platform-prod"         = { "id" = "111111211121", "ou" = "Prod" }
      "analytics-prod"        = { "id" = "111111221122", "ou" = "Prod" }
      "platform-sandbox"      = { "id" = "111111231123", "ou" = "Sandbox" }
    }

    units = {
      "Security"       = null
      "Infrastructure" = null
      "Workloads"      = null
      "NonProd"        = "Workloads"
      "Prod"           = "Workloads"
      "Sandbox"        = null
      "Suspended"      = null
    }

    emails = {
      "sec-audit"             = "sec-audit@example.com"
      "sec-log-archive"       = "sec-log-archive@example.com"
      "sec-identity"          = "sec-identity@example.com"
      "infra-shared-services" = "infra-shared-services@example.com"
      "infra-networking"      = "infra-networking@example.com"
      "infra-devops"          = "infra-devops@example.com"
      "platform-dev"          = "platform-dev@example.com"
      "platform-stage"        = "platform-stage@example.com"
      "analytics-dev"         = "analytics-dev@example.com"
      "platform-prod"         = "platform-prod@example.com"
      "analytics-prod"        = "analytics-prod@example.com"
      "platform-sandbox"      = "platform-sandbox@example.com"
    }
  }

  assert {
    condition     = length(aws_organizations_account.member) == 12
    error_message = "Wrong account count"
  }
}
