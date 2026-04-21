module "iam" {
  source = "../../modules/iam"

  role_name            = "eks-deploy-role"
  github_repo = "transact-pd/fns-netmenu-infrastructure"

  # Set to false if the GitHub OIDC Identity Provider already exists in the AWS account.
  create_oidc_provider = true
}
