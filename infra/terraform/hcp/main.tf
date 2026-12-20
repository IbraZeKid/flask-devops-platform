terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  required_version = ">= 1.14.0"
}

provider "random" {}

variable "environment" {
  description = "Nom de l'environnement, utilisé comme préfixe"
  type        = string
}

resource "random_pet" "bello" {
  prefix = var.environment
  length = 3
}

variable "owner" {
  type = string
}

output "nom" {
  value = random_pet.bello.id
}
output "owner" {
  value = var.owner
}