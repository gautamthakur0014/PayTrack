terraform {
  required_version = ">= 1.10"

  backend "s3" {
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws  = { source = "hashicorp/aws", version = "~> 5.80" }
    helm = { source = "hashicorp/helm", version = "~> 2.17" }
  }
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "extra_admin_arns" {
  type    = list(string)
  default = []
}

provider "aws" {
  region = var.region
  default_tags {
    tags = { Project = "paytrack", Environment = "dev", ManagedBy = "terraform" }
  }
}

provider "helm" {
  kubernetes {
    host                   = module.platform.cluster_endpoint
    cluster_ca_certificate = base64decode(module.platform.cluster_ca)
    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args        = ["eks", "get-token", "--cluster-name", module.platform.cluster_name, "--region", var.region]
    }
  }
}

module "platform" {
  source = "../../modules/platform"

  env              = "dev"
  region           = var.region
  app_domain       = "dev.getgautam.co.uk"
  root_domain      = "getgautam.co.uk"
  vpc_cidr         = "10.10.0.0/16"
  node_desired     = 2
  extra_admin_arns = var.extra_admin_arns
}
