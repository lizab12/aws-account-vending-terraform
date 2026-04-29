variable "aws_region" {
  description = "Primary AWS region for account vending operations."
  type        = string
  default     = "us-east-1"
}

variable "default_tags" {
  description = "Default tags applied to supported AWS resources."
  type        = map(string)
  default     = {}
}

variable "identity_store_id" {
  description = "IAM Identity Center identity store ID."
  type        = string
}

variable "sso_instance_arn" {
  description = "IAM Identity Center instance ARN."
  type        = string
}

variable "permission_set_groups" {
  description = "Permission set to group assignments by account key."
  type = map(list(object({
    permission_set_arn = string
    group_id           = string
  })))
  default = {}
}

variable "accounts" {
  description = "AWS accounts to vend."
  type = map(object({
    name      = string
    email     = string
    parent_id = string
    tags      = optional(map(string), {})
  }))
}

