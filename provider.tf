provider "aws" {
    region = var.aws_region
    profile = "ORT"
}
#provider "docker" {
#    registry_auth {
#        address = "registry-1.docker.io"
#        username = var.dockerhub_username 
#        password = var.dockerhub_token
#    }
#}