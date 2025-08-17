terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# modules/mysql/main.tf - MySQL module
resource "docker_image" "mysql" {
  name         = "mysql:${var.mysql_version}"
  keep_locally = false
}

resource "docker_container" "mysql" {
  image = docker_image.mysql.image_id
  name  = "mysql-db"
  
  # Environment variables required for MySQL
  env = [
    "MYSQL_ROOT_PASSWORD=${var.db_root_password}",
    "MYSQL_DATABASE=${var.db_name}",
    "MYSQL_USER=${var.db_user}",
    "MYSQL_PASSWORD=${var.db_password}"
  ]
  
  # Connect to the app network
  networks_advanced {
    name = var.network_id
  }
  
  # MySQL port
  ports {
    internal = 3306
    external = 3306
  }
  
  # Health check
  healthcheck {
    test         = ["CMD", "mysqladmin", "ping", "-h", "localhost"]
    interval     = "30s"
    timeout      = "10s"
    retries      = 3
    start_period = "60s"
  }
  
  # Restart policy
  restart = "unless-stopped"
  
  # Labels for better organization
  labels {
    label = "service"
    value = "database"
  }
  
  labels {
    label = "environment"
    value = "development"
  }
}