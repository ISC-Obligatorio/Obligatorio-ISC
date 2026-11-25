output "db_endpoint" {
    description = "Endpoint de la RDS"
    value       = aws_db_instance.e-commerce-db.address  
}