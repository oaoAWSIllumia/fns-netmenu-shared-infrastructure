# Network foundation for shared EKS workloads (isolated from application repos).
module "vpc" {
  source = "../../modules/vpc"

  cluster_name = var.cluster_name
  vpc_cidr     = var.vpc_cidr
}
