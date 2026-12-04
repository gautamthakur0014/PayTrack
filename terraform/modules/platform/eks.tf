data "aws_iam_role" "deploy" {
  name = "paytrack-gha-deploy-${var.env}"
}

locals {
  admin_policy = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_entries = merge(
    {
      gha_deploy = {
        principal_arn       = data.aws_iam_role.deploy.arn
        policy_associations = { admin = { policy_arn = local.admin_policy, access_scope = { type = "cluster" } } }
      }
    },
    {
      for i, arn in var.extra_admin_arns : "admin-${i}" => {
        principal_arn       = arn
        policy_associations = { admin = { policy_arn = local.admin_policy, access_scope = { type = "cluster" } } }
      }
    }
  )
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.37"

  cluster_name    = local.name
  cluster_version = var.cluster_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  cluster_endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true
  access_entries                           = local.access_entries

  cluster_addons = {
    coredns    = { most_recent = true }
    kube-proxy = { most_recent = true }
    vpc-cni    = { most_recent = true, before_compute = true }
  }

  eks_managed_node_groups = {
    default = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = [var.node_instance_type]
      min_size       = var.node_min
      max_size       = var.node_max
      desired_size   = var.node_desired
    }
  }
}
