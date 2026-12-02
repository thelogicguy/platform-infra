output "github_actions_role_arn" {
  description = "IAM role ARN for the trusted GitHub Actions workflow."
  value       = module.identity.github_actions_role_arn
}