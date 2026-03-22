output "frontend_repo" {
  value = data.aws_ecr_repository.frontend.repository_url
}

output "auth_repo" {
  value = data.aws_ecr_repository.auth.repository_url
}

output "api_repo" {
  value = data.aws_ecr_repository.api.repository_url
}