variable "environment" {
    description = "Environment using this network, such as dev, staging, or production"
    type        = string
}

variable "vpc_cidr" {
    description = "IPv4 CIDR range for the VPC"
    type        = string
}

variable "availability_zones" {
    description = "Three valid Availability Zone names for this AWS account"
    type        = list(string)

    validation {
        condition = length(var.availability_zones) == 3 && length(distinct(var.availability_zones)) == 3
        error_message = "You must provide exactly three distinct availability zones."
    }
}

variable "public_subnet_cidrs" {
    description = "CIDR ranges for the three public subnets, in AZ order"
    type        = list(string)

    validation {
        condition = length(var.public_subnet_cidrs) ==3
        error_message = "Provide exactly three public subnet CIDR ranges."
    }
}

variable "private_subnet_cidrs" {
    description = "CIDR ranges for the three private subnets, in AZ order"
    type        = list(string)

    validation {
        condition = length(var.private_subnet_cidrs) == 3
        error_message = "Provide exactly three private subnet CIDR ranges."
    }
}

variable "cluster_name" {
    description = "EKS cluster name used for Kubernetes subnet discovery tags"
    type        = string
}

variable "tags" {
    description = "Common tags applied to network resources"
    type        = map(string)
    default = {}
}
