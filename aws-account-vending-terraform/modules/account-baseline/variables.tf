variable "account_id" {
  description = "AWS account ID to baseline."
  type        = string
}

variable "budget_limit_usd" {
  description = "Monthly budget limit in USD."
  type        = number
  default     = 1000
}

variable "budget_notification_email" {
  description = "Email address for budget alerts."
  type        = string
}

