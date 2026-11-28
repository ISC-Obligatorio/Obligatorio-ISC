# Data source para AMI sin hardcodeo
data "aws_ami" "ami" {
    most_recent = true
    owners      = ["amazon"]

    filter {
      name      = "name"
      values    = ["al2023-ami-*-x86_64"] # Ami Amazon Linux 2023
    }
}


resource "aws_launch_template" "launch_template" {
    name_prefix     = "e-commerce-"
    image_id        = data.aws_ami.ami.id
    instance_type   = "t3.micro"

    #vpc_security_group_ids = [var.sg_template_id]
    network_interfaces {
        associate_public_ip_address = true
        security_groups             = [var.sg_template_id]
    }

    block_device_mappings {
        device_name = "/dev/xvda"
        ebs {
            volume_size             = 30
            volume_type             = "gp3"
            delete_on_termination   = true
        }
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
    docker run -d \
        --name ecommerce-app \
        --restart always \
        -p 80:80 \
        -e DB_HOST="${var.db_host}" \
        -e DB_NAME="ecommerce" \
        -e DB_USER="${var.username}" \
        -e DB_PASS="${var.password}" \
        seba904/obligatorio-isc:latest
    docker exec ecommerce-app cat /var/www/html/db-settings.sql > /home/ec2-user/db-settings.sql
    chown ec2-user:ec2-user /home/ec2-user/db-settings.sql
    mysql -h "${var.db_host}" -u admin -padmin1234 ecommerce < /home/ec2-user/db-settings.sql
    EOF
    )
}
