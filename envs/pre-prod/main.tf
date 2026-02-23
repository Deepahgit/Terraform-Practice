module "app_sg" {
  source = "../../modules/security-group"

  name   = "preprod-app-sg"
  vpc_id = var.vpc_id

  ingress_rules = []
}

module "rds_sg" {
  source = "../../modules/security-group"

  name   = "preprod-rds-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port     = 3306
      to_port       = 3306
      protocol      = "tcp"
      source_sg_ids = [module.app_sg.id]
    },
    {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["49.37.120.88/32"]
  }
  ]
}

module "redis_sg" {
  source = "../../modules/security-group"

  name   = "preprod-redis-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port     = 6379
      to_port       = 6379
      protocol      = "tcp"
      source_sg_ids = [module.app_sg.id]
    }
  ]
}

module "mq_sg" {
  source = "../../modules/security-group"

  name   = "preprod-mq-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port     = 61617
      to_port       = 61617
      protocol      = "tcp"
      source_sg_ids = [module.app_sg.id]
    }
  ]
}
module "efs_sg" {
  source = "../../modules/security-group"

  name   = "preprod-efs-sg"
  vpc_id = var.vpc_id

  ingress_rules = [
    {
      from_port     = 2049
      to_port       = 2049
      protocol      = "tcp"
      source_sg_ids = [module.app_sg.id]
    }
  ]
}

module "rds" {
  source        = "../../modules/rds"
  identifier    = "preprod-mysql"
  subnet_ids    = var.private_subnet_ids
  sg_id         = module.rds_sg.id
  db_username   = var.db_username
  db_password   = var.db_password
}

module "elasticache" {
  source     = "../../modules/elasticache"
  subnet_ids = var.private_subnet_ids
  sg_id      = module.redis_sg.id
  cluster_id  = "conv-preprod-redis"
  subnet_group_name  = "preprod-redis-subnet-group"
}

module "amazonmq" {
  source      = "../../modules/amazonmq"
  mq_password = var.db_password
  broker_name = "preprod-mq"
}

module "efs" {
  source     = "../../modules/efs"
  subnet_ids = var.private_subnet_ids
  sg_id      = module.efs_sg.id

}
