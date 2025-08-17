# outputs.tf - Root outputs
output "network_name" {
  description = "Name of the created Docker network"
  value       = module.network.network_name
}

output "mysql_container_name" {
  description = "Name of the MySQL container"
  value       = module.mysql.mysql_container_name
}

output "flask_container_name" {
  description = "Name of the Flask app container"
  value       = module.flask_app.flask_container_name
}

output "application_url" {
  description = "URL to access the Flask application"
  value       = "http://localhost:${var.host_port}"
}

output "mysql_connection_info" {
  description = "MySQL connection information"
  value = {
    host     = module.mysql.mysql_container_name
    database = var.db_name
    username = var.db_user
  }
  sensitive = false
}