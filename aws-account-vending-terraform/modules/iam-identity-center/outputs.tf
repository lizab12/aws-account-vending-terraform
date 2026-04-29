output "assignment_count" {
  description = "Number of IAM Identity Center assignments managed by this module."
  value       = length(aws_ssoadmin_account_assignment.group)
}

