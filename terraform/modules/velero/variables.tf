variable "name" {
  type = string
}

variable "oidc_provider_arn" {
  type = string
}

variable "oidc_provider_url" {
  type = string
}

variable "force_destroy" {
  type    = bool
  default = true
}

variable "backup_retention_days" {
  type    = number
  default = 7
}
