variable "region" {
  type    = string
  default = "us-east-1"
}

variable "project" {
  type    = string
  default = "ironclad"
}

variable "cluster_version" {
  type    = string
  default = "1.36"
}

variable "nat_mode" {
  type    = string
  default = "instance"
}

variable "node_instance_types" {
  type    = list(string)
  default = ["m7i-flex.large"]
}

variable "node_capacity_type" {
  type    = string
  default = "ON_DEMAND"
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "cluster_public_access_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "enable_waf" {
  type    = bool
  default = true
}

variable "enable_rds" {
  type    = bool
  default = false
}
