terraform {
  required_providers {
    random = {
        version = ">= 3.6.0"
    }
  }
  required_version = ">= 1.14.0"
}

provider "random" {}

variable "environment" {
  type = string
}

resource "random_pet" "bello" {
  prefix = var.environment
}

output "nom" {
  value = random_pet.bello.id
}