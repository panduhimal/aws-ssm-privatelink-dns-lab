module "vpc" {
  source = "./modules/network"

  vpc_cidr_block      = var.vpc_cidr_block
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr

  project_prefix         = var.project_prefix
  iam_role_flow_logs_arn = module.iam.iam_role_flow_logs_arn

  private_sg_id = module.compute.allow_outbound_https_sg_id
}

module "iam" {
  source = "./modules/auth"
}

module "compute" {
  source = "./modules/compute"

  vpc_id                    = module.vpc.vpc_id
  public_subnet_id          = module.vpc.public_subnet_id
  private_subnet_id         = module.vpc.private_subnet_id
  iam_instance_profile_name = module.iam.ssm_profile_name
  instance_type             = var.ec2_instance_type
}
