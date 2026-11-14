resource "aws_security_group" "lb_sg" {
    name = "lb_sg"
    description = "SG para Load Balancer. Permite todo trafico HTTP y manda hacia instancias"
    vpc_id = var.sg_vpc_id

    # Trafico entrante solo http puerto 80 desde cualquier ip"
    ingress {
        from_port = 80
        to_port = 80
        protocol = "http"
        cidr_blocks = ["0.0.0.0/0"]
    }

    # Trafico saliente hacia sg de instancia (creada mas abajo)
    egress {
        from_port = 80
        to_port = 80
        protocol = "http"
        security_groups = [aws_security_group.template_sg.id]
    }
}

resource "aws_security_group" "template_sg" {
    name = "template_sg"
    description = "SG para Template (Instancias) Permite trafico solo desde el load balancer y hacia rds"
    vpc_id = var.sg_vpc_id

    # Permito solo trafico http desde el load balancer
    ingress {
        from_port = 80
        to_port = 80
        protocol = "http"
        security_groups = [aws_security_group.lb_sg.id]
    }

    # Permito trafico de cualquier tipo hacia rds para consultas de database (creada mas abajo)
    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        security_groups = [aws_security_group.sg_rds.id]
    }
}

resource "aws_security_group" "sg_rds" {
    name = "sg_rds"
    description = "Permito trafico solo desde SGs de instancia"
    vpc_id = var.sg_vpc_id

    # Permito trafico solo desde las instancias por tcp
    ingress {
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        security_groups = [aws_security_group.template_sg.id]
    }
}