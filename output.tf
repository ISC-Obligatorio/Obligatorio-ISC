output "instances_status" {
  value = module.ASG.health_status
}

output "lb-dns" {
    description = "DNS"
    value       = module.load_balancer.lb-dns
    depends_on = [  
        output.instances_status
    ]
}