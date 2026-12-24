output "budget_names" {

  description = "Budget names"
  value       = keys(aws_budgets_budget.member)
}
