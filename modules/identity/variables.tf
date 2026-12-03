variable "github_owner" {
  description = "GitHub username or organization that owns the trusted repository."
  type        = string
}

variable "github_owner_id" {
  description = "GitHub user/organization numeric ID."
  type        = string
}

variable "github_repository" {
  description = "repository allowed to assume the AWS role"
  type        = string
}

variable "github_repository_id" {
  description = "GitHub repository numeric ID."
  type        = string
}

variable "github_branch" {
  description = "Branch allowed to assume the AWS role."
  type        = string
}

variable "role_name" {
  description = "Name of the IAM role assumed by GitHub Actions."
  type        = string
  default     = "github-actions-infra"
}