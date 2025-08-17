# main.tf - Root configuration file
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Configure the Docker Provider
provider "docker" {
  host = var.docker_host
}

# Network Module
module "network" {
  source = "./modules/network"
  
  network_name = var.network_name
}

# MySQL Module
module "mysql" {
  source = "./modules/mysql"
  
  network_id    = module.network.network_id
  mysql_version = var.mysql_version
  db_name       = var.db_name
  db_user       = var.db_user
  db_password   = var.db_password
  db_root_password = var.db_root_password
}

# Flask App Module
module "flask_app" {
  source = "./modules/flask_app"
  
  network_id     = module.network.network_id
  mysql_host     = module.mysql.mysql_container_name
  db_name        = var.db_name
  db_user        = var.db_user
  db_password    = var.db_password
  app_port       = var.app_port
  host_port      = var.host_port
  flask_app_name = var.flask_app_name
}