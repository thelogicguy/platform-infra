output "github_actions_role_arn" {
  description = "IAM role ARN assumed by the trusted GitHub Actions workflow"
  value       = aws_iam_role.github_actions.arn
}