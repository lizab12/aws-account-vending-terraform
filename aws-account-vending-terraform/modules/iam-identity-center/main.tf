locals {
  assignments = flatten([
    for account_key, assignments in var.permission_set_groups : [
      for assignment in assignments : {
        key                = "${account_key}-${assignment.group_id}-${basename(assignment.permission_set_arn)}"
        account_key        = account_key
        account_id         = var.accounts[account_key].id
        group_id           = assignment.group_id
        permission_set_arn = assignment.permission_set_arn
      }
      if contains(keys(var.accounts), account_key)
    ]
  ])
}

resource "aws_ssoadmin_account_assignment" "group" {
  for_each = {
    for assignment in local.assignments : assignment.key => assignment
  }

  instance_arn       = var.sso_instance_arn
  permission_set_arn = each.value.permission_set_arn

  principal_id   = each.value.group_id
  principal_type = "GROUP"

  target_id   = each.value.account_id
  target_type = "AWS_ACCOUNT"
}

