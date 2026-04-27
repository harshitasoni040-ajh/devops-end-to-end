terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {
  host = "tcp://${var.docker_host_ip}:2375"
}

# 1. THE NETWORK
resource "docker_network" "private_network" {
  name = "my_app_network"
}

# 2. PROMETHEUS (Corrected Volume Path)
resource "docker_container" "prometheus" {
  name  = "prometheus"
  image = "prom/prometheus:latest"
  networks_advanced { 
    name    = docker_network.private_network.name 
    aliases = ["prometheus"] # THIS IS THE KEY
  }
  ports {
    internal = 9090
    external = 9090
  }
  volumes {
    volume_name    = "prometheus_data"
    container_path = "/etc/prometheus" 
  }
  command = ["--config.file=/etc/prometheus/prometheus.yml"]
}

# 3. GRAFANA
resource "docker_container" "grafana" {
  name  = "grafana"
  image = "grafana/grafana:latest"
  networks_advanced { name = docker_network.private_network.name }
  ports {
    internal = 3000
    external = 3000
  }
}

# 4. THE DATABASE (Cleaned up)
resource "docker_container" "db" {
  name    = "my_database"
  image   = "mariadb:latest"
  restart = "always"
  
  networks_advanced { name = docker_network.private_network.name }
  
  env = [
    "MYSQL_ROOT_PASSWORD=${var.db_password}",
    "MYSQL_DATABASE=payments_db"
  ]
  
  volumes {
    host_path      = "/home/harshita/projects/devops-end-to-end/init-db"
    container_path = "/docker-entrypoint-initdb.d"
  }

  volumes {
    host_path      = "/home/harshita/projects/devops-end-to-end/db_data"
    container_path = "/var/lib/mysql"
  }
}

# 5. THE PAYMENTS API (v5)
resource "docker_container" "app" {
  name    = "payments_api"
  image   = "harshitaas/harshita-app:v5"
  restart = "always"
  
  networks_advanced { name = docker_network.private_network.name }
  
  ports {
    internal = 80
    external = 8080
  }

  env = [
    "MYSQL_ROOT_PASSWORD=${var.db_password}"
  ]
}