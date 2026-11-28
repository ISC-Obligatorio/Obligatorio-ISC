variable "sg_template_id" {} # Me lo pasa archivo main desde el modulo SG
variable "db_host" {
    description = "Endpoint DNS de la base de datos"
    type        = string  
}
variable "username" {
    type = string
}
variable "password" {
    type = string
    sensitive = true # Oculta valor de las salidas de Terraform
    ephemeral = true # Evita que Terraform persista el valor de la variable en archivos State y Plan
}