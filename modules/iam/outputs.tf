output "iam_role_arn" {
  description = "The ARN of the IAM Role created for GitHub Actions."
  value       = aws_iam_role.this.arn
}

output "iam_role_name" {
  description = "The name of the IAM Role created for GitHub Actions."
  value       = aws_iam_role.this.name
}
