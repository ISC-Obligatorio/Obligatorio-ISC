module "vpc" {
    source                  = "./Networking"
    vpc_cidr                = var.vpc_cidr
    subnet-publica-1        = var.subnet-publica-1
    subnet-publica-2        = var.subnet-publica-2
    subnet-privada-rds-1    = var.subnet-privada-rds-1
    subnet-privada-rds-2    = var.subnet-privada-rds-2
    availability-zone-az1   = var.availability-zone-az1
    availability-zone-az2   = var.availability-zone-az2
}

module "database" {
    source                  = "./database"
    vpc_id                  = module.vpc.vpc_id
    private_subnet_rds_ids  = [
        module.vpc.subnet_privada_rds_1_id,
        module.vpc.subnet_privada_rds_2_id
    ]
    asg_sg_id   = "sg-temporal"
    username    = var.username
    password    = var.password
}