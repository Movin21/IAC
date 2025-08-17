terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# modules/flask_app/main.tf - Flask app module

# Use the existing config file from FlaskApp/config/db_config.py
# No need to generate a template file since we're using the existing one

# Build the Flask app Docker image
resource "docker_image" "flask_app" {
  name         = "${var.flask_app_name}:latest"
  keep_locally = false
}

# Create the Flask app container
resource "docker_container" "flask_app" {
  image = docker_image.flask_app.image_id
  name  = "${var.flask_app_name}-container"
  
  # Connect to the same network as MySQL
  networks_advanced {
    name = var.network_id
  }
  
  # Port mapping
  ports {
    internal = var.app_port
    external = var.host_port
  }
  
  # Mount the existing config file
  volumes {
    host_path      = abspath("${path.root}/FlaskApp/config/db_config.py")
    container_path = "/app/config/db_config.py"
    read_only      = true
  }
  
  # Environment variables
  env = [
    "FLASK_APP=app.py",
    "FLASK_ENV=development",
    "PYTHONPATH=/app"
  ]
  
  # Health check
  healthcheck {
    test         = ["CMD", "curl", "-f", "http://localhost:${var.app_port}/health"]
    interval     = "30s"
    timeout      = "10s"
    retries      = 3
    start_period = "40s"
  }
  
  # Restart policy
  restart = "unless-stopped"
  
  # Labels
  labels {
    label = "service"
    value = "web-app"
  }
  
  labels {
    label = "environment"
    value = "development"
  }
  
  # Ensure MySQL is ready first
  depends_on = [docker_image.flask_app]
}