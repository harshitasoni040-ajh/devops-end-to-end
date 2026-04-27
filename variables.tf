variable "docker_host_ip" {
  description = "The IP address for the Docker daemon"
  type        = string
}

variable "db_password" {
  description = "Password for the MariaDB root user"
  type        = string
  sensitive   = true
}

variable "app_port" {
  description = "External port for the Nginx web app"
  type        = number
}