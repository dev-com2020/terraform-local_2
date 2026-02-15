terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "2.6.2"
    #   version = "~> 2.6"
    }
     random = {
      source = "hashicorp/random"
      version = "3.8.1"
    }
    docker = {
      source = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}
provider "docker" {
  host = "unix:///var/run/docker.sock"
}