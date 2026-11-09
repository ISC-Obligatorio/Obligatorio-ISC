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

variable "subnet-privada-1" {
    description = "cidr block subnet privada az1"
    type = string
    default = "10.0.3.0/24"
}

variable "subnet-privada-2" {
    description = "cidr block subnet privada az2"
    type = string
    default = "10.0.4.0/24"
}

variable "subnet-privada-rds-1" {
    description = "cidr block subnet privada az1"
    type = string
    default = "10.0.5.0/24"
}

variable "subnet-privada-rds-2" {
    description = "cidr block subnet privada az2"
    type = string
    default = "10.0.6.0/24"
}

variable "availability-zone-az1" {
    type = string
    default = "us-east-1a"
}

variable "availability-zone-az2" {
    type = string
    default = "us-east-1b"
}