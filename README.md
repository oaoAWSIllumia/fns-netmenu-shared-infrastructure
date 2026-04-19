# fns-netmenu-shared-infrastructure

Terraform deploys:

- **VPC** — public/private subnets, NAT, routing (module: `modules/vpc`)
- **EKS** — cluster, managed node group, KMS, IRSA, admin access entry (module: `modules/eks`)

Root configs live under `environments/<env>/` (e.g. `environments/dev`).

## Prerequisites

- AWS credentials with permission to create the above resources
- Terraform `>= 1.3`

## Remote state (first time)

1. `cd bootstrap` — copy `terraform.tfvars.example` to `terraform.tfvars`, set `state_bucket_name`, then `terraform init` and `terraform apply`.
2. `cd ../environments/dev` — copy `backend.hcl.example` to `backend.hcl`, set bucket/table/region from bootstrap outputs.
3. `terraform init -backend-config=backend.hcl` (add `-migrate-state` if replacing local state).

## Deploy

```bash
cd environments/dev
terraform plan -var-file=dev.auto.tfvars
terraform apply -var-file=dev.auto.tfvars
```

Inputs are in `environments/dev/dev.auto.tfvars`.
