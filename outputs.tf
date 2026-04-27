output "website_url" {
  description = "Access your custom Nginx website here"
  value       = "http://localhost:${var.app_port}"
}

output "database_gui_url" {
  description = "Access your Database Management Dashboard here"
  value       = "http://localhost:8081"
}

output "database_internal_ip" {
  description = "The internal IP of the MariaDB container"
  value       = docker_container.db.network_data[0].ip_address
}