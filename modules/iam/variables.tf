variable "role_name" {
  type        = string
  description = "The name of the IAM role to create for GitHub Actions deployment."
  default     = "eks-deploy-role"
}

variable "github_repo" {
  type        = string
  description = "The GitHub repository to trust for OIDC in format 'org/repo'."
  default     = "transact-pd/fns-netmenu-infrastructure"
}

variable "create_oidc_provider" {
  type        = bool
  description = "Whether to create the GitHub Actions OIDC identity provider in AWS. Set to false if it already exists in your AWS account."
  default     = true
}
