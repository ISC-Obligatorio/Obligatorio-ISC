# provider.tf
variable "aws_region" {
    description = "region de aws"
    type        = string
}

# Networking
variable "vpc_cidr" {
    description = "cidr block vpc"
    type        = string
}

variable "subnet-publica-1" {
    description = "cidr block subnet publica az1"
    type        = string
}

variable "subnet-publica-2" {
    description = "cidr block subnet publica az2"
    type        = string
}

variable "subnet-privada-rds-1" {
    description = "cidr block subnet privada az1"
    type        = string
}

variable "subnet-privada-rds-2" {
    description = "cidr block subnet privada az2"
    type        = string
}

variable "availability-zone-az1" {
    type    = string
}

variable "availability-zone-az2" {
    type    = string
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