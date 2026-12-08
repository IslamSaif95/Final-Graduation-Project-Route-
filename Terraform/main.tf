module "vpc" {
  source               = "./Modules/vpc"
  name_prefix          = var.name_prefix
  vpc_cidr             = var.vpc_cidr
  AZs                  = var.AZs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  create_nat_per_AZ    = var.create_nat_per_AZ
  tags                 = var.tags
}

module "eks" {
  source             = "./Modules/EKS"
  cluster_name       = var.cluster_name
  cluster_subnet_ids = concat(module.vpc.public_subnet_ids, module.vpc.private_subnet_ids)
  node_subnet_ids    = module.vpc.private_subnet_ids
}
