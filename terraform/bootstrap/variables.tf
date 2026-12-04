# AWS region 
variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "domain_name" {
  type    = string
  default = "getgautam.co.uk"
}


variable "github_owner" {
  type = string
  description = "owner name"
}

variable "github_owner_id" {
  type = string
  description = "owner id"
}

variable "github_repo" {
  type = string
  description = "repo name"
}

variable "github_repo_id" {
  type = string
  description = "repo id"
}

# aws console user
variable "operator_user_name" {
  type    = string
  default = "terraform_user"
}