output "cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "service_name" {
  value = aws_ecs_service.app.name
}

output "execution_role_arn" {
  value = aws_iam_role.ecs_execution.arn
}