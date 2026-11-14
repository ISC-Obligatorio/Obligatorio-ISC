provider "aws" {
    region = var.aws_region
    access_key = var.access_key
    secret_key = var.secret_key
    token = var.token
}

#provider "docker" {
#    registry_auth {
#        address = "registry-1.docker.io"
#        username = var.dockerhub_username 
#        password = var.dockerhub_token
#    }
#}