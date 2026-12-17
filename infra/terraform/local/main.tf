terraform {
  required_version = ">= 1.12.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = var.image
  keep_locally = false

  lifecycle {
    create_before_destroy = true
  }
}

resource "docker_container" "web" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.external_port
  }

  lifecycle {
    postcondition {
      condition     = length(self.network_data) > 0 && self.network_data[0].ip_address != ""
      error_message = "Le conteneur ${var.container_name} n'a pas obtenu d'adresse IP : il n'a pas démarré correctement."
    }
  }
}
