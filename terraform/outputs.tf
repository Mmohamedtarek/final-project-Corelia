output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "db_subnets" {
  value = module.vpc.db_subnets
}

output "alb_dns" {
  value = module.alb.alb_dns
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "ecs_cluster_name" {
  value = module.ecs.cluster_name
}

output "ecs_service_name" {
  value = module.ecs.service_name
}

output "ecs_execution_role_arn" {
  value = module.ecs.execution_role_arn
}