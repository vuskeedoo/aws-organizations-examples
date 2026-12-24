output "assignments" {

  description = "Assignments"
  value       = sort(keys(aws_ssoadmin_account_assignment.binding))
}
