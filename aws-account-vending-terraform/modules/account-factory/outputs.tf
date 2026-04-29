output "accounts" {
  description = "Created AWS account metadata."
  value = {
    for key, account in aws_organizations_account.this : key => {
      id        = account.id
      arn       = account.arn
      name      = account.name
      email     = account.email
      parent_id = account.parent_id
    }
  }
}

