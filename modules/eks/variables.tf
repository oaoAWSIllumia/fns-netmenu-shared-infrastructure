variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the cluster will be deployed"
  type        = string
}

variable "private_subnets" {
  description = "List of private subnet IDs for the EKS worker nodes and control plane"
  type        = list(string)
}

variable "node_instance_type" {
  description = "Instance type for the EKS managed node group"
  type        = string
}

variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "cluster_admin_iam_user_name" {
  description = "IAM user name to grant EKS cluster admin via access entry"
  type        = string
}

variable "cluster_admin_principal_arn" {
  description = "Optional full IAM principal ARN for cluster admin."
  type        = string
  default     = null
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}
