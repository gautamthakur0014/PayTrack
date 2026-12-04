variable "env" {
  type = string
}

# AWS region.
variable "region" {
  type = string
}

variable "app_domain" {
  type = string
}

variable "root_domain" {
  type = string
}

variable "cluster_version" {
  type    = string
  default = "1.35"
}

variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}
variable "node_desired" {
  type    = number
  default = 2
}
variable "node_min" {
  type    = number
  default = 1
}
variable "node_max" {
  type    = number
  default = 3
}

variable "vpc_cidr" {
  type = string
}

variable "extra_admin_arns" {
  type    = list(string)
  default = []
}
