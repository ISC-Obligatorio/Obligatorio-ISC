resource "aws_lb_target_group" "lb_tg" {
    name        = "lb-tg"  # cambio de nombre lb_tg por lb-tg
    port        = 80
    protocol    = "HTTP"
    vpc_id      = var.network_vpc_id
    target_type = "instance"

    # Verifico que las instancias anden bien y puedan recibir trafico
    health_check {
      path      = "/"
      protocol  = "HTTP" # correccion de sintaxis
    }
}