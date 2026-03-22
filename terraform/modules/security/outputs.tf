output "alb_sg" {
  value = aws_security_group.alb.id
}

output "ecs_sg" {
  value = aws_security_group.ecs.id
}

output "db_sg" {
  value = aws_security_group.db.id
}