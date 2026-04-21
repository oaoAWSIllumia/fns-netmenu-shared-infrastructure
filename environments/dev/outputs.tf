output "cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint for the Kubernetes control plane"
  value       = module.eks.cluster_endpoint
}

output "kubeconfig_command" {
  description = "Command to configure kubectl to access the cluster"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${module.eks.cluster_name}"
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "AWS_ROLE_ARN_TERRAFORM" {
  description = "IAM Role ARN for GitHub Actions deployments"
  value       = module.iam.iam_role_arn
}

output "AWS_ROLE_NAME_TERRAFORM" {
  description = "IAM Role name for GitHub Actions deployments"
  value       = module.iam.iam_role_name
}
