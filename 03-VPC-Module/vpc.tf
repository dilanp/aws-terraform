
module "vpc" {
  source = "./modules/vpc"
  environment    = var.environment
  vpc_cidr       = var.vpc_cidr
  subnet_newbits = var.subnet_newbits
  tags           = var.tags
}
