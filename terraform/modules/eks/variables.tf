variable "cluster_name" {
  type = string
}

variable "cluster_version" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "public_access_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "node_instance_types" {
  type    = list(string)
  default = ["m7i-flex.large"]

  validation {
    condition = alltrue([
      for t in var.node_instance_types :
      contains(["t3.micro", "t3.small", "c7i-flex.large", "m7i-flex.large"], t)
    ])
    error_message = "Instance type is not eligible on the AWS Free plan."
  }
}

variable "node_capacity_type" {
  type    = string
  default = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.node_capacity_type)
    error_message = "node_capacity_type must be ON_DEMAND or SPOT."
  }
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 3
}

variable "node_disk_size" {
  type    = number
  default = 20
}

variable "cluster_log_types" {
  type    = list(string)
  default = []
}

variable "log_retention_days" {
  type    = number
  default = 3
}
