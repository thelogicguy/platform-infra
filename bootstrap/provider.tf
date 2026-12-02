# Configures AWS provider to create resources in the region specified by the aws_region variable

provider "aws" {
  region = var.aws_region
}