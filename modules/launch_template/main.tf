# Data source para AMI sin hardcodeo
data "aws_ami" "ami" {
    most_recent = true
    owners = ["amazon"]

    filter {
      name = "name"
      values = ["al2023-ami-*-x86_64"] # Ami Amazon Linux 2023
    }
}


resource "aws_launch_template" "launch_template" {
    name_prefix = "e-commerce-"
    image_id = data.aws_ami.ami.id
    instance_type = "t3.micro"

    #vpc_security_group_ids = [var.sg_template_id]
    network_interfaces {
        associate_public_ip_address = true
        security_groups = [var.sg_template_id]
    }

    # user data hecho y cambio de base64decode por base64encode
    user_data = base64encode(<<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y docker mariadb105
    systemctl enable docker
    systemctl start docker
    usermod -aG docker ec2-user
    docker pull seba904/obligatorio-isc:latest
    docker rm -f ecommerce-app || true
    docker run -d \
        --name ecommerce-app \
        --restart always \
        -p 80:80 \
        -e DB_HOST="e-commerce-db-instance.cm2grq1jvbub.us-east-1.rds.amazonaws.com" \
        -e DB_NAME="ecommerce" \
        -e DB_USER="admin" \
        -e DB_PASS="12345678" \
        seba904/obligatorio-isc:latest
        mysql -h e-commerce-db-instance.cm2grq1jvbub.us-east-1.rds.amazonaws.com -u admin -p12345678 -e "CREATE DATABASE IF NOT EXISTS ecommerce;"
        docker exec ecommerce-app cat /var/www/html/db-settings.sql | mysql -h e-commerce-db-instance.cm2grq1jvbub.us-east-1.rds.amazonaws.com -u admin -p12345678 ecommerce < /home/adler/Documents/e-commerce-obligatorio-2025/db-settings.sql
    EOF
    )
}