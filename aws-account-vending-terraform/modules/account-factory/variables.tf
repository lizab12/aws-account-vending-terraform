variable "accounts" {
  description = "AWS accounts to create or manage."
  type = map(object({
    name      = string
    email     = string
    parent_id = string
    tags      = optional(map(string), {})
  }))
}

