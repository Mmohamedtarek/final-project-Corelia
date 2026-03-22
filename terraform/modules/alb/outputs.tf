output "alb_dns" {
  description = "DNS name of the ALB"
  value       = aws_lb.app.dns_name
}

output "alb_arn" {
  description = "ARN of the ALB"
  value       = aws_lb.app.arn
}

output "frontend_target_group_arn" {
  value = aws_lb_target_group.frontend.arn
}

output "api_target_group_arn" {
  value = aws_lb_target_group.api.arn
}

output "auth_target_group_arn" {
  value = aws_lb_target_group.auth.arn
}

output "frontend_listener_arn" {
  value = aws_lb_listener.frontend.arn
}

output "api_listener_arn" {
  value = aws_lb_listener.api.arn
}

output "auth_listener_arn" {
  value = aws_lb_listener.auth.arn
}