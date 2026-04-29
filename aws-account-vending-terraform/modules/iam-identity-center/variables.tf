variable "accounts" {
  description = "Account metadata keyed by account alias."
  type = map(object({
    id        = string
    arn       = string
    name      = string
    email     = string
    parent_id = string
  }))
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

