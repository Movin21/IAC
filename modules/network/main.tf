terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# modules/network/main.tf - Network module
resource "docker_network" "app_network" {
  name = var.network_name
  
  driver = "bridge"
  
  ipam_config {
    subnet = "172.20.0.0/16"
  }
  
  labels {
    label = "environment"
    value = "development"
  }
  
  labels {
    label = "project"
    value = "flask-app"
  }
}