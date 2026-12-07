# Prevents running the configuration with an older Terraform version && tells Terraform whcih provider plugins to install
# This ensures compatibility and proper provider management

terraform {
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.59"
    }
  }
}