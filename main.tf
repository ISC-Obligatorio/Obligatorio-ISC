module "vpc" {
    source                  = "./modules/Networking"
    vpc_cidr                = var.vpc_cidr
    subnet-publica-1        = var.subnet-publica-1
    subnet-publica-2        = var.subnet-publica-2
    subnet-privada-rds-1    = var.subnet-privada-rds-1
    subnet-privada-rds-2    = var.subnet-privada-rds-2
    availability-zone-az1   = var.availability-zone-az1
    availability-zone-az2   = var.availability-zone-az2
}

# Leo el archivo JSON del directorio principal de Terraform para las credenciales de la DB
locals {
    credentials = jsondecode(file("${path.root}/credentials.json"))
}

module "database" {
    source                  = "./modules/database"
    vpc_id                  = module.vpc.vpc_id
    private_subnet_rds_ids  = [
        module.vpc.subnet_privada_rds_1_id,
        module.vpc.subnet_privada_rds_2_id
    ]
    asg_sg_id   = module.ASG.asg_id

    # Leo del archivo local las credenciales
    username    = local.credentials.username
    password    = local.credentials.password

    # Le mando el id del SG del RDS
    sg_rds_id = module.security_groups.sg_rds_id

    # Depends ON para esperar a que el módulo del que es dependiente termine
    depends_on = [
        module.vpc,
        module.security_groups
    ]
}

module "target_group" {
    source = "./modules/target_group"

    # Saco el vpc_id del módulo de VPC (Networking)
    network_vpc_id = module.vpc.vpc_id

    depends_on = [ 
        module.vpc
    ]
}

module "ASG" {
    source = "./modules/ASG"

    # Saco el target_group_arn del modulo de lb_tg (Target Group)
    target_group_arn = module.target_group.target_group_arn

    asg_subnet_publica_1 = module.vpc.lb_subnet_publica_1_id   #asg_subnet_publica_1 = var.subnet-publica-1  pasar el id no el cidr
    asg_subnet_publica_2 = module.vpc.lb_subnet_publica_2_id 

    # Saco el launch_template_id del modulo de launch_template
    launch_template_id = module.launch_template.launch_template_id

    # Depends ON para esperar a que el módulo del que es dependiente termine
    depends_on = [  
        module.vpc,
        module.launch_template,
        module.target_group,
        module.database # Creo las instancias despues de la database para que una vez se creen ya puedan acceder a la misma
    ]
}

module "launch_template" {
    source = "./modules/launch_template"

    # Le paso el output del security group
    sg_template_id      = module.security_groups.sg_template_id
    db_host             = module.database.db_endpoint

    # Leo del archivo local las credenciales
    username    = local.credentials.username
    password    = local.credentials.password

    # Depends ON para esperar a que el módulo del que es dependiente termine
    depends_on = [  
        module.security_groups
    ]
}

module "load_balancer" {
    source = "./modules/load_balancer"

    # Le paso subnets al lb
    lb_subnet_publica_1 = module.vpc.lb_subnet_publica_1_id # mismo caso que modulo asg
    lb_subnet_publica_2 = module.vpc.lb_subnet_publica_2_id 

    # Le paso el TG arn al LB
    lb_tg_arn = module.target_group.target_group_arn

    # Le paso el output del security group
    sg_lb_id = module.security_groups.sg_lb_id

    #  Depends ON para esperar a que el módulo del que es dependiente termine
    depends_on = [  
        module.vpc,
        module.security_groups,
        module.target_group
    ]
}

module "security_groups" {
    source = "./modules/security_groups"

    sg_vpc_id = module.vpc.vpc_id

    #  Depends ON para esperar a que el módulo del que es dependiente termine
    depends_on = [  
        module.vpc
    ]
}

#Agrego la pass harcodeada del rds en tfvars (cambiar esto). 
#NOTA: PONER TODOS LOS VALUES DE VARIABLES EN TFVARS Y QUE NO QUEDEN 
#POR DEFAULT EN variables.tf (Funciona igual pero no queda prolijo)