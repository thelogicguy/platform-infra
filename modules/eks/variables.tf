variable "cluster_name" {
    description = "Name of the EKS cluster"
    type = string
}

variable "kubernetes_version" {
    description = "Kubernetes version for the EKS cluster"
    type = string
    default = "1.37"
}

variable "vpc_id" {
    description = "Vpc ID where EKS will be deployed."
    type = string
}

variable "private_subnet_ids" {
    description = "Private subnet IDs used by EKS."
    type = list(string)
}

variable "public_api_cidrs" {
    description = "Public IPv4 CIDRs permitted to reach the kubernetes API."
    type = list(string)

    validation {
        condition = length(var.public_api_cidrs) > 0
        error_message = "At least one trusted public API CIDR must be supplied"
    }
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

variable "environment" {
    description = "Environment name"
    type = string
}

variable "tags" {
    description = "Common resource tags"
    type = map(string)
    default = {}
}