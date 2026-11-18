resource "aws_lb_target_group" "lb_tg" {
    name        = "lb_tg"
    port        = 80
    protocol    = "HTTP"
    vpc_id      = var.network_vpc_id
    target_type = "instance"

    # Verifico que las instancias anden bien y puedan recibir trafico
    health_check {
      path      = "/"
      protocol  = "HTPP"
    }
}