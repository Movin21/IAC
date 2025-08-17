# modules/flask_app/outputs.tf - Flask app module outputs
output "flask_container_name" {
  description = "Name of the Flask app container"
  value       = docker_container.flask_app.name
}

output "flask_container_id" {
  description = "ID of the Flask app container"
  value       = docker_container.flask_app.id
}

output "flask_image_name" {
  description = "Name of the Flask app Docker image"
  value       = docker_image.flask_app.name
}