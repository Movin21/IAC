# variables.tf - Root variables
variable "network_name" {
  description = "Name of the Docker network"
  type        = string
  default     = "flask-app-network"
}

variable "mysql_version" {
  description = "MySQL Docker image version"
  type        = string
  default     = "8.0"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "flaskapp"
}

variable "db_user" {
  description = "Database user"
  type        = string
  default     = "flaskuser"
}

variable "db_password" {
  description = "Database password"
  type        = string
  default     = "flaskpass123"
  sensitive   = true
}

variable "db_root_password" {
  description = "MySQL root password"
  type        = string
  default     = "rootpass123"
  sensitive   = true
}

variable "app_port" {
  description = "Port the Flask app runs on inside container"
  type        = number
  default     = 5000
}

variable "host_port" {
  description = "Port to expose on host machine"
  type        = number
  default     = 8080
}

variable "flask_app_name" {
  description = "Name for the Flask app container and image"
  type        = string
  default     = "flask-list-app"
}

# Docker host connection string. Defaults to Windows named pipe for Docker Desktop on Windows.
# On Linux/macOS, set this to "unix:///var/run/docker.sock" or export TF_VAR_docker_host.
variable "docker_host" {
  description = "Docker host connection string for the Docker provider"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}