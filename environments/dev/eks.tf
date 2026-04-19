# EKS control plane and managed node groups (depends on VPC).
module "eks" {
  source = "../../modules/eks"

  cluster_name                = var.cluster_name
  cluster_version             = var.cluster_version
  environment                 = var.environment
  vpc_id                      = module.vpc.vpc_id
  private_subnets             = module.vpc.private_subnets
  node_instance_type          = var.node_instance_type
  desired_size                = var.desired_size
  cluster_admin_iam_user_name = var.cluster_admin_iam_user_name
  cluster_admin_principal_arn = var.cluster_admin_principal_arn
}
