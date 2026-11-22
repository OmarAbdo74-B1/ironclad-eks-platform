variable "name" {
  type = string
}

variable "scope" {
  type    = string
  default = "REGIONAL"

  validation {
    condition     = contains(["REGIONAL", "CLOUDFRONT"], var.scope)
    error_message = "scope must be REGIONAL or CLOUDFRONT."
  }
}

variable "managed_rule_groups" {
  type = map(number)
  default = {
    AWSManagedRulesCommonRuleSet          = 10
    AWSManagedRulesKnownBadInputsRuleSet  = 20
    AWSManagedRulesSQLiRuleSet            = 30
    AWSManagedRulesAmazonIpReputationList = 40
  }
}

variable "rate_limit" {
  type    = number
  default = 1000

  validation {
    condition     = var.rate_limit == 0 || var.rate_limit >= 10
    error_message = "rate_limit must be 0 or at least 10."
  }
}

variable "rate_limit_priority" {
  type    = number
  default = 1
}

variable "enable_logging" {
  type    = bool
  default = false
}

variable "log_retention_days" {
  type    = number
  default = 3
}

variable "tags" {
  type    = map(string)
  default = {}
}