output "role_arn" {

  description = "Role arn"
  value       = aws_iam_role.pipeline.arn
}
