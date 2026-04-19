output "state_bucket_name" {
  description = "S3 bucket for Terraform state — use in backend.hcl as bucket"
  value       = aws_s3_bucket.terraform_state.id
}

output "lock_table_name" {
  description = "DynamoDB table for state locking — use in backend.hcl as dynamodb_table"
  value       = aws_dynamodb_table.terraform_locks.name
}

output "aws_region" {
  description = "Region where the bucket and table were created"
  value       = var.aws_region
}
