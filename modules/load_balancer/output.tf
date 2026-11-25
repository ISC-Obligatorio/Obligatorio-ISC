output "lb-dns" {
    description = "DNS"
    value       = aws_lb.lb.dns_name
}