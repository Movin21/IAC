# modules/mysql/variables.tf - MySQL module variables
variable "network_id" {
  description = "ID of the Docker network to connect to"
  type        = string
}

variable "mysql_version" {
  description = "Version of MySQL to use"
  type        = string
  default = "8.0"
}

variable "db_name" {
  description = "Name of the database to create"
  type        = string
}

variable "db_user" {
  description = "Database user to create"
  type        = string
}

variable "db_password" {
  description = "Password for the database user"
  type        = string
  sensitive   = true
}

variable "db_root_password" {
  description = "MySQL root password"
  type        = string
  sensitive   = true
}