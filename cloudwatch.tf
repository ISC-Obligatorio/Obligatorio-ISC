resource "aws_cloudwatch_metric_alarm" "alb_unhealthy" {
  alarm_name          = "ecommerce-alb-unhealthy"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "UnHealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Average"
  threshold           = 0
  alarm_description   = "Alerta cuando una instancia ec2 falla el health check del target group"

  dimensions = {
    LoadBalancer = module.load_balancer.lb_arn
    TargetGroup  = module.target_group.tg_arn
  }
}

resource "aws_cloudwatch_metric_alarm" "rds_cpu" {
  alarm_name          = "ecommerce-rds-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alerta cuando la cpu de la base de datos supera el 80%"

  dimensions = {
    DBInstanceIdentifier = module.database.db_identifier
  }
}

resource "aws_cloudwatch_metric_alarm" "asg_cpu" {
  alarm_name          = "ecommerce-asg-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alerta cuando la cpu del auto scaling group supera el 80%"

  dimensions = {
    AutoScalingGroupName = module.ASG.asg_name
  }
}