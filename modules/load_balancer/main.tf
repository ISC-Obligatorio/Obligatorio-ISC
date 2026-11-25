resource "aws_lb" "lb" {
    name                = "lb"
    internal            = false # Permito tráfico desde fuera
    load_balancer_type  = "application"
    subnets             = [var.lb_subnet_publica_1, var.lb_subnet_publica_2] # agregue var.
    security_groups     = [var.sg_lb_id] 
}

resource "aws_lb_listener" "lb_listener" {
    load_balancer_arn   = aws_lb.lb.arn
    port                = 80
    protocol            = "HTTP"

    #Defino lo que hago con el trafico entrante (Lo mando al target group)
    default_action {
      type              = "forward"
      target_group_arn  = var.lb_tg_arn
    }
}