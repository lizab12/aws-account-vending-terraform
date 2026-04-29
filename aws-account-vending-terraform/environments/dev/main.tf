module "account_factory" {
  source = "../../modules/account-factory"

  accounts = var.accounts
}

module "iam_identity_center" {
  source = "../../modules/iam-identity-center"

  accounts              = module.account_factory.accounts
  identity_store_id     = var.identity_store_id
  sso_instance_arn      = var.sso_instance_arn
  permission_set_groups = var.permission_set_groups
}

