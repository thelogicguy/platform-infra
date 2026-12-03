variable "github_owner" {
  description = "GitHub username or organization that owns this project."
  type        = string
}
variable "github_repository" {
  description = "GitHub repository name."
  type        = string
}

variable "github_branch" {
  description = "GitHub branch name."
  type        = string
}

variable "github_owner_id" {
  description = "GitHub owner numeric ID."
  type        = string
}

variable "github_repository_id" {
  description = "GitHub repository numeric ID."
  type        = string
}
