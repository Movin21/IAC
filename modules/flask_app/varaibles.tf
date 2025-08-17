# modules/flask_app/variables.tf - Flask app module variables
variable "network_id" {
  description = "ID of the Docker network to connect to"
  type        = string
}

variable "mysql_host" {
  description = "MySQL container name/hostname"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_user" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "app_port" {
  description = "Port the Flask app runs on inside container"
  type        = number
}

variable "host_port" {
  description = "Port to expose on host machine"
  type        = number
}

variable "flask_app_name" {
  description = "Name for the Flask app container and image"
  type        = string
}