output "state_bucket_name" {
  description = "Name of s3 bucket used for Terraform state"
  value       = aws_s3_bucket.terraform_state.id
}

output "state_bucket_arn" {
  description = "ARN for the s3 bucket used for Terraform state"
  value       = aws_s3_bucket.terraform_state.arn
}