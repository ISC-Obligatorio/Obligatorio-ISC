# provider.tf
variable "aws_region" {
    description = "region de aws"
    type        = string
    default     = "us-east-1"
}

variable "access_key" {
    description = "access key de aws"
    type        = string
    sensitive   = true
}

variable "secret_key" {
    description = "secret key de aws"
    type        = string
    sensitive   = true
}

variable "token" {
    description = "session token de aws"
    type        = string
    sensitive   = true  
}

variable "dockerhub_username" {
    description = "value"
    type        = string
    default     = "value"
}

variable "dockerhub_token" {
    description = "value"  
    type        = string
    sensitive   = true
}

# Networking
variable "vpc_cidr" {
    description = "cidr block vpc"
    type        = string
    default     = "10.0.0.0/16"
}

variable "subnet-publica-1" {
    description = "cidr block subnet publica az1"
    type        = string
    default     = "10.0.1.0/24"
}

variable "subnet-publica-2" {
    description = "cidr block subnet publica az2"
    type        = string
    default     = "10.0.2.0/24"
}

variable "subnet-privada-rds-1" {
    description = "cidr block subnet privada az1"
    type        = string
    default     = "10.0.5.0/24"
}

variable "subnet-privada-rds-2" {
    description = "cidr block subnet privada az2"
    type        = string
    default     = "10.0.6.0/24"
}

variable "availability-zone-az1" {
    type    = string
    default = "us-east-1a"
}

variable "availability-zone-az2" {
    type    = string
    default = "us-east-1b"
}

#database
variable "DB_USER" {
    description = "username obligatorio"
    type        = string
    sensitive   = true
}

variable "DB_PASS" {
    description = "contraseña de minimo 8 caracteres"
    type        = string
    sensitive   = true
}

variable "DB_HOST" {
    description = ""
    type        = string
    sensitive   = true
}

variable "DB_NAME" {
    description = ""
    type        = string
    sensitive   = true
}