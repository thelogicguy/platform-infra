variable "aws_region" {
  description = "AWS region for this environment."
  type        = string
  default     = "eu-north-1"
}

variable "vpc_cidr" {
  description = "CIDR block assigned to this environment's VPC."
  type        = string
}

variable "availability_zones" {
  description = "Three AWS Availability Zone names."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR ranges for public subnets."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR ranges for private subnets."
  type        = list(string)
}

variable "cluster_name" {
  description = "Name reserved for this environment's EKS cluster."
  type        = string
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