variable "private_subnet_rds_ids" {
    type = list(string)  
}

variable "vpc_id" {
    type = string  
}

variable "asg_sg_id" {
    type = string  
}

variable "username" {
    type = string
}

variable "password" {
    type = string  
}