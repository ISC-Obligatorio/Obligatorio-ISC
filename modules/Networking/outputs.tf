output "vpc_id" {
  value = aws_vpc.vpc-e-commerce.id
}

output "subnet_privada_rds_1_id" {
  value = aws_subnet.subnet-privada-rds-1.id
}

output "subnet_privada_rds_2_id" {
  value = aws_subnet.subnet-privada-rds-2.id
}

output "lb_subnet_publica_1_id" {         # ultimos outputs agregados 
  value = aws_subnet.subnet-publica-1.id
}

output "lb_subnet_publica_2_id" {
  value = aws_subnet.subnet-publica-2.id
}