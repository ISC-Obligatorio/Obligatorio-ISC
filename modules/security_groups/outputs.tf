# Creo outputs para poder asignar los SG a sus respectivos recursos
output "sg_lb_id" {
    value = aws_security_group.lb_sg.id
}

output "sg_template_id" {
    value = aws_security_group.template_sg.id
}

output "sg_rds_id" {
value = aws_security_group.sg_rds.id
}