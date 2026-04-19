# FNS Netmenu — shared infrastructure

Terraform for **shared** platform resources that support the Netmenu application family (and related services), **not** tied to a single application repository. Application and DevOps repos stay focused on app delivery; infrastructure code lives here.

## Layout (modular, environment-based)

| Path | Purpose |
|------|---------|
| `bootstrap/` | One-time S3 bucket + DynamoDB table for Terraform remote state |
| `modules/vpc/` | Reusable VPC (public/private subnets, NAT, tags for EKS) |
| `modules/eks/` | Reusable EKS cluster + managed node groups + access entries |
| `environments/<env>/` | Per-environment root: wires modules with env-specific variables |

### Why not one `main.tf` for everything?

Enterprise-style Terraform separates **concerns** and **lifecycles**: networking (VPC) vs compute orchestration (EKS) vs future additions (ALB, ECS, messaging, multi-region) each get clear boundaries—implemented here as **modules** and **separate root files** (`vpc.tf`, `eks.tf`) so changes stay reviewable and teams can extend without a single monolithic file.

## Remote state (S3 + DynamoDB)

1. **Bootstrap** the bucket and lock table (once per account/region):

   ```bash
   cd bootstrap
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars — set a globally unique state_bucket_name
   terraform init
   terraform apply
   ```

2. **Point `dev` at the backend** — copy and fill `environments/dev/backend.hcl.example` → `backend.hcl` using bootstrap outputs (`state_bucket_name`, `lock_table_name`, `aws_region`).

3. **Initialize** the environment (migrate if you already have local `terraform.tfstate`):

   ```bash
   cd environments/dev
   terraform init -backend-config=backend.hcl
   # If upgrading from local state:
   # terraform init -backend-config=backend.hcl -migrate-state
   ```

State file path in S3 is keyed by environment (`.../dev/terraform.tfstate`); add `staging`, `prod` later with their own `key` in each env’s `backend.hcl`.

## Deploy (example: `dev`)

Requires `backend.hcl` as above.

```bash
cd environments/dev
terraform plan -var-file=dev.auto.tfvars
terraform apply -var-file=dev.auto.tfvars
```

## Variables

Use `*.auto.tfvars` per environment (see `environments/dev/dev.auto.tfvars`). Set `cluster_name` to match your shared platform naming; avoid app-only names unless that cluster is truly dedicated.
