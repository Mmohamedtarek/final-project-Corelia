variable "ecs_sg" {
  description = "Security group for ECS tasks"
  type        = string
}

variable "public_subnets" {
  description = "Public subnets for ECS tasks"
  type        = list(string)
}

variable "frontend_target_group_arn" {
  description = "Frontend ALB target group ARN"
  type        = string
}

variable "api_target_group_arn" {
  description = "API ALB target group ARN"
  type        = string
}

variable "auth_target_group_arn" {
  description = "Auth ALB target group ARN"
  type        = string
}

variable "frontend_image" {
  description = "Frontend Docker image"
  type        = string
}

variable "api_image" {
  description = "API Docker image"
  type        = string
}

variable "auth_image" {
  description = "Auth Docker image"
  type        = string
}