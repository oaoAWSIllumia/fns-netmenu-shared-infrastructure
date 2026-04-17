output "cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint for the Kubernetes control plane"
  value       = module.eks.cluster_endpoint
}

output "node_security_group_id" {
  description = "Security group ID attached to the EKS nodes"
  value       = module.eks.node_security_group_id
}

output "node_group_details" {
  description = "Details about the EKS managed node groups"
  value       = module.eks.eks_managed_node_groups
}
