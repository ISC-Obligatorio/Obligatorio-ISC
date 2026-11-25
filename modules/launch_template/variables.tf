variable "sg_template_id" {} # Me lo pasa archivo main desde el modulo SG
variable "db_host" {
    description = "Endpoint DNS de la base de datos"
    type        = string  
}