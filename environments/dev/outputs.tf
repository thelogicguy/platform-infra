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


output "eks_cluster_name" {
  description = "Name of the EKS cluster."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Kubernetes API endpoint."
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_version" {
  description = "Kubernetes version."
  value       = module.eks.cluster_version
}

output "eks_node_security_group_id" {
  description = "Worker-node security group ID."
  value       = module.eks.node_security_group_id
}

output "eks_oidc_provider_arn" {
  description = "EKS OIDC provider ARN."
  value       = module.eks.oidc_provider_arn
}
