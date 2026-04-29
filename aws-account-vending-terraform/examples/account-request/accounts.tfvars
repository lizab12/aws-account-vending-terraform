accounts = {
  app_dev = {
    name      = "app-dev"
    email     = "aws-app-dev@example.com"
    parent_id = "ou-abcd-12345678"
    tags = {
      Environment = "dev"
      CostCenter  = "12345"
      Owner       = "platform@example.com"
    }
  }
}

permission_set_groups = {
  app_dev = [
    {
      permission_set_arn = "arn:aws:sso:::permissionSet/ssoins-1234567890abcdef/ps-adminexample"
      group_id           = "11111111-1111-1111-1111-111111111111"
    },
    {
      permission_set_arn = "arn:aws:sso:::permissionSet/ssoins-1234567890abcdef/ps-readonlyexample"
      group_id           = "22222222-2222-2222-2222-222222222222"
    }
  ]
}

