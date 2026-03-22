resource "aws_db_subnet_group" "main" {
  name       = "webportal-db-subnets"
  subnet_ids = var.db_subnets

  tags = {
    Name = "webportal-db-subnet-group"
  }
}

resource "aws_db_instance" "db" {

  identifier = "webportal-db"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage = 20

  db_name  = "webportal"
  username = var.db_username
  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_sg]

  publicly_accessible = false

  storage_encrypted       = true
  backup_retention_period = 0
  deletion_protection     = true

  # Optional but recommended
  auto_minor_version_upgrade = true

  multi_az = false

  skip_final_snapshot = true

  tags = {
    Name = "webportal-db"
  }
}