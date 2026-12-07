module "network" {
  source = "../../modules/network"

  environment         = "prod"
  vpc_cidr            = var.vpc_cidr
  availability_zones  = var.availability_zones
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  cluster_name        = var.cluster_name

  tags = {
    ManagedBy = "Terraform"
  }
}

module "network" {
  source = "../../modules/network"

  environment         = "prod"
  vpc_cidr            = var.vpc_cidr
  availability_zones  = var.availability_zones
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  cluster_name        = var.cluster_name

  tags = {
    ManagedBy = "Terraform"
  }
}

module "eks" {
  source = "../../modules/eks"

  cluster_name = var.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids

  public_api_cidrs = var.public_api_cidrs

  node_instance_types = var.node_instance_types
  node_min_size       = var.node_min_size
  node_desired_size   = var.node_desired_size
  node_max_size       = var.node_max_size
  node_disk_size      = var.node_disk_size

  environment = "prod"

  tags = {
    ManagedBy = "Terraform"
  }
}