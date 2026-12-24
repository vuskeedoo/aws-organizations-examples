provider "aws" { region = "us-east-1" }
variable "email" { type = string }
module "cost" {
  source = "../../modules/cost-management"
  email  = var.email
}
output "budgets" { value = module.cost.budget_names }
