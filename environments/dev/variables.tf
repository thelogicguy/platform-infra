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

variable "aws_region" {
  description = "AWS region for this environment."
  type        = string
  default     = "eu-north-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR range."
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones for this environment."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDR ranges."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDR ranges."
  type        = list(string)
}

variable "cluster_name" {
  description = "Name of the EKS cluster."
  type        = string
}