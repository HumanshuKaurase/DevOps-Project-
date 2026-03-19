
module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  public_subnets = var.public_subnets
  private_subnets = var.private_subnets
  env = var.env
}

module "sg" {
  source = "./modules/security-group"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"
  instance_type = var.instance_type
  subnet_id = module.vpc.public_subnet_ids[0]
  env = var.env
}

module "s3" {
  source = "./modules/s3"
  env = var.env
}
