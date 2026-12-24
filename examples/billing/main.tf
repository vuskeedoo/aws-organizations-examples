variable "email" {
  type = string
}

provider "aws" {
  region = "us-east-1"
}

module "cost" {
  source = "../../modules/cost-management"

  email = var.email
}

output "budgets" {
  value = module.cost.budget_names
}
