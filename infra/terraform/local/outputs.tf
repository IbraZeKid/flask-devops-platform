output "container_id" {
  description = "ID du conteneur Docker"
  value       = docker_container.web.id
}

output "url" {
  description = "URL de test"
  value       = "http://localhost:${var.external_port}"
}