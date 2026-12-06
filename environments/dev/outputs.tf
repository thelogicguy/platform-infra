output "github_actions_role_arn" {
  description = "IAM role ARN for the trusted GitHub Actions workflow."
  value       = module.identity.github_actions_role_arn
}

output "vpc_id" {
  description = "VPC ID for this environment."
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR range."
  value       = module.network.vpc_cidr
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs for EKS workloads."
  value       = module.network.private_subnet_ids
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs."
  value       = module.network.nat_gateway_ids
}