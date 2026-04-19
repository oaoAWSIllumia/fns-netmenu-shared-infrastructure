# Bootstrap: remote state (S3 + DynamoDB)

Run **once per AWS account/region** (or when you need a dedicated state bucket).

1. Pick a **globally unique** S3 bucket name (e.g. `228899689374-us-east-1-terraform-state`).

2. Create `terraform.tfvars`:

   ```hcl
   state_bucket_name = "YOUR-UNIQUE-BUCKET-NAME"
   aws_region        = "us-east-1"
   # lock_table_name = "fns-netmenu-terraform-locks"  # optional override
   ```

3. Apply:

   ```bash
   cd bootstrap
   terraform init
   terraform apply
   ```

4. Copy outputs into `environments/<env>/backend.hcl` (see `backend.hcl.example` in each environment).

Keep this bootstrap’s own state **local** (default), or store it in a separate bucket if your org requires it.
