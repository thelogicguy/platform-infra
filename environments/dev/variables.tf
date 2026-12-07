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

variable "node_instance_types" {
    description = "EC2 instance type used by the managed node group"
    type = list(string)
}

variable "node_desired_size" {
    description = "Initial desired number of worker nodes"
    type = number
}

variable "node_min_size" {
    description = "Minimum number of worker nodes"
    type = number
}

variable "node_max_size" {
    description = "Maximum number of worker nodes"
    type = number
}

variable "node_disk_size" {
    description = "Worker node root disk in GiB."
    type = number
    default = 50
}

variable "kubernetes_version" {
    description = "Kubernetes version for the EKS cluster"
    type = string
    default = "1.37"
}

variable "public_api_cidrs" {
    description = "Public IPv4 CIDRs permitted to reach the kubernetes API."
    type = list(string)

    validation {
        condition = length(var.public_api_cidrs) > 0
        error_message = "At least one trusted public API CIDR must be supplied"
    }
}