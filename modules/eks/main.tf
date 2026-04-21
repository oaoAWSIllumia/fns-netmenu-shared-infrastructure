data "aws_caller_identity" "current" {}

locals {
  cluster_admin_principal_arn = coalesce(
    var.cluster_admin_principal_arn,
    "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/${var.cluster_admin_iam_user_name}"
  )
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_endpoint_public_access = true

  cluster_enabled_log_types = ["api", "audit"]

  enable_irsa = true

  vpc_id                   = var.vpc_id
  subnet_ids               = var.private_subnets
  control_plane_subnet_ids = var.private_subnets

  eks_managed_node_groups = {
    default = {
      min_size     = 1
      max_size     = 3
      desired_size = var.desired_size

      instance_types = [var.node_instance_type]
      labels         = {} # matches EKS API; avoids stale state vs empty labels
    }
  }

  access_entries = {
    cluster_admin = {
      principal_arn = local.cluster_admin_principal_arn
      policy_associations = {
        cluster_admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }

  tags = {
    Terraform   = "true"
    Environment = var.environment
  }
}
