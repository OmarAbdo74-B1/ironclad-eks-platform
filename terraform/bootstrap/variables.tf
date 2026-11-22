variable "region" {
  type    = string
  default = "us-east-1"
}

variable "project" {
  type    = string
  default = "ironclad"
}

variable "ecr_repositories" {
  type    = list(string)
  default = ["ironclad-backend", "ironclad-frontend"]
}

variable "ecr_keep_images" {
  type    = number
  default = 3
}

variable "state_noncurrent_days" {
  type    = number
  default = 30
}
