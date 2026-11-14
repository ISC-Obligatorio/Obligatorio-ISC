resource "aws_db_subnet_group" "db_subnet_group" {
    name        = "e-commerce-database"
    subnet_ids  = var.private_subnet_rds_ids
    tags = {
      Name = "e-commerce-db"
    }
}

resource "aws_security_group" "e-commerce-db-sg" {
    name    = "e-commerce-db-sg"
    vpc_id  = var.vpc_id
    ingress {
        from_port       = 3306
        to_port         = 3306
        protocol        = "tcp"
        cidr_blocks     = ["10.0.0.0/16"] # modificar por el security group id
        description     = "acceso mysql"
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "e-commerce-sb-sg"
    }
}

resource "aws_db_instance" "e-commerce-db" {
    identifier              = "e-commerce-db-instance"
    allocated_storage       = 20
    engine                  = "mysql"
    engine_version          = "5.7"
    instance_class          = "db.t3.micro"
    db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
    vpc_security_group_ids  = [aws_security_group.e-commerce-db-sg.id]
    publicly_accessible     = false 
    multi_az                = true
    username                = var.username
    password                = var.password
    skip_final_snapshot     = true
    tags = {
        Name = "e-commerce-db"
    }
}