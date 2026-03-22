data "aws_ecr_repository" "frontend" {
  name = "frontend"
}

data "aws_ecr_repository" "auth" {
  name = "auth"
}

data "aws_ecr_repository" "api" {
  name = "api"
}