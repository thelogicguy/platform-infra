terraform {
  backend "s3" {
    bucket       = "eks-gitops-tfstate-179897609798"
    key          = "prod/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}