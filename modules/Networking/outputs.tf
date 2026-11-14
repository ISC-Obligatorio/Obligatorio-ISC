output "vpc_id" {
  value = aws_vpc.vpc-e-commerce.id
}

output "subnet_privada_rds_1_id" {
  value = aws_subnet.subnet-privada-rds-1.id
}

output "subnet_privada_rds_2_id" {
  value = aws_subnet.subnet-privada-rds-2.id
}