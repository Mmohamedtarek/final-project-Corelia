variable "db_subnets" {
  type = list(string)
}

variable "db_sg" {
  type = string
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type      = string
  default   = "Admin12345!"
  sensitive = true
}