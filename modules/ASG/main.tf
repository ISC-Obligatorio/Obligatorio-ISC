resource "aws_autoscaling_group" "ASG" {
    name                        = "ASG"
    min_size                    = 2
    max_size                    = 3
    desired_capacity            = 2

    vpc_zone_identifier         = [var.asg_subnet_publica_1, var.asg_subnet_publica_2]

    target_group_arns           = [var.target_group_arn]  # agregue los []

    # Detecto si una instancia falla en el TG para reemplazarla
    health_check_type           = "ELB"
    health_check_grace_period   = 300

    launch_template {
        id                      = var.launch_template_id
        version                 = "$Latest" # error sintaxis
    }
}