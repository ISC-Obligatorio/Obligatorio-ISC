output "asg_id" {
    value = aws_autoscaling_group.ASG.id
}

# Para mostrar cuando las instancias estén Healthy (la paso a main)
output "health_status" {
    value = "Healthy"
    depends_on = [  
        aws_autoscaling_group.ASG
    ]
}