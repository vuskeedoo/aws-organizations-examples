output "account_names" {
  description = "Account names"
  value       = local.names
}

output "member_ids" {
  description = "Member ids"

  value = {
    for k, v in local.members :
    k => var.create_members ? aws_organizations_account.member[k].id : v.id
  }
}

output "ou_ids" {
  description = "Ou ids"
  value       = local.units
}

output "root_id" {
  description = "Root id"
  value       = local.root
}
