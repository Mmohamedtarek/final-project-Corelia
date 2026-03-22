output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnets" {
  value = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]
}

output "private_subnets" {
  value = [
    aws_subnet.app_1.id,
    aws_subnet.app_2.id
  ]
}

output "db_subnets" {
  value = [
    aws_subnet.db_1.id,
    aws_subnet.db_2.id
  ]
}