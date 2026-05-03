module "network" {
  source = "./modules/network"

  env                   = var.env
  vpc_cidr              = var.vpc_cidr
  public_subnet_1_cidr  = var.public_subnet_1_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
  availability_zone_1   = var.availability_zone_1
  availability_zone_2   = var.availability_zone_2
}

module "rds" {
  source = "./modules/rds"

  env                = var.env
  private_subnet_ids = [ module.network.private_subnet_1_id, module.network.private_subnet_2_id ]

  db_username = var.db_username
  db_password = var.db_password
}

module "elasticache" {
  source = "./modules/elasticache"

  env                = var.env
  private_subnet_ids = [ module.network.private_subnet_1_id, module.network.private_subnet_2_id ]
}