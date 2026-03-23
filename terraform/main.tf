# VPC Module
module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

# Security Groups
module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

# ECR Module
module "ecr" {
  source = "./modules/ecr"
}

# ALB Module
module "alb" {
  source         = "./modules/alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  alb_sg_id      = module.security.alb_sg
}

# ECS Module
module "ecs" {
  source = "./modules/ecs"
  ecs_sg                   = module.security.ecs_sg
  public_subnets           = module.vpc.public_subnets
  frontend_target_group_arn = module.alb.frontend_target_group_arn
  api_target_group_arn      = module.alb.api_target_group_arn
  auth_target_group_arn     = module.alb.auth_target_group_arn
  frontend_image           = "356302822980.dkr.ecr.us-east-1.amazonaws.com/frontend:latest"
  api_image                = "356302822980.dkr.ecr.us-east-1.amazonaws.com/api:latest"
  auth_image               = "356302822980.dkr.ecr.us-east-1.amazonaws.com/auth:latest"
}
# RDS Module
module "rds" {
  source     = "./modules/rds"
  db_subnets = module.vpc.db_subnets
  db_sg      = module.security.db_sg
}

# IAM Module
module "iam" {
  source = "./modules/iam"
}

terraform {
  backend "s3" {
    bucket         = "my-terraform-states-mohamed-webportal"
    key            = "webportal/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-webportal"
    encrypt        = true
  }
}