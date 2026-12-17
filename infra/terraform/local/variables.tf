variable "container_name" {
  description = "Nom du conteneur nginx"
  type        = string
  default     = "lab-nginx"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,62}$", var.container_name))
    error_message = "container_name : minuscules, chiffres et tirets uniquement, 2 à 63 caractères, sans tiret au début."
  }
}

variable "external_port" {
  description = "Port exposé sur la machine hôte"
  type        = number
  default     = 8000

  validation {
    condition     = var.external_port >= 1024 && var.external_port <= 65535
    error_message = "external_port doit être compris entre 1024 et 65535 (les ports inférieurs demandent les droits root)."
  }
}

variable "image" {
  description = "Image nginx avec un tag explicite"
  type        = string
  default     = "nginx:stable-alpine"

  validation {
    condition     = can(regex("^[^:]+:.+$", var.image)) && !endswith(var.image, ":latest")
    error_message = "image doit avoir un tag explicite, différent de latest (exemple : nginx:stable-alpine)."
  }
}
