module "vpc" {
  source = "./modules/network"

  vpc_cidr_block     = var.vpc_cidr_block
  public_subnet_cidr = var.public_subnet_cidr
}

module "iam" {
  source = "./modules/auth"
}
