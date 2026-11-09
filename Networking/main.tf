# VPC
resource "aws_vpc" "vpc-e-commerce" {
  cidr_block            = var.vpc_cidr
  enable_dns_support    = true # habilita dns interno
  enable_dns_hostnames  = true # asigna nombres dns publicos automaticamente
  tags = {
    Name = "vpc-e-commerce"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "igateway" {
  vpc_id = aws_vpc.vpc-e-commerce.id
  tags = {
    Name = "igateway"
  }
}

# Subnets publicas
resource "aws_subnet" "subnet-publica-1" {
    vpc_id                  = aws_vpc.vpc-e-commerce.id
    cidr_block              = var.subnet-publica-1
    availability_zone       = var.availability-zone-az1
    map_public_ip_on_launch = true  # asigna direcciones ipv4 publicas a recursos dentro de la subred
    tags = {
      Name = "subnet-publica-1"
    }
}

resource "aws_subnet" "subnet-publica-2" {
    vpc_id                  = aws_vpc.vpc-e-commerce.id
    cidr_block              = var.subnet-publica-2
    availability_zone       = var.availability-zone-az2
    map_public_ip_on_launch = true
    tags = {
      Name = "subnet-publica-2"
    }
}

# Subnets privadas 
resource "aws_subnet" "subnet-privada-1" {
    vpc_id                  = aws_vpc.vpc-e-commerce.id
    cidr_block              = var.subnet-privada-1
    availability_zone       = var.availability-zone-az1
    map_public_ip_on_launch = false
    tags = {
      Name = "subnet-privada-1"
    }
}

resource "aws_subnet" "subnet-privada-2" {
    vpc_id                  = aws_vpc.vpc-e-commerce.id
    cidr_block              = var.subnet-privada-2
    availability_zone       = var.availability-zone-az2
    map_public_ip_on_launch = false
    tags = {
      Name = "subnet-privada-2"
    }
}

# RDS
resource "aws_subnet" "subnet-privada-rds-1" {
  vpc_id                    = aws_vpc.vpc-e-commerce.id
  cidr_block                = var.subnet-privada-rds-1
  availability_zone         = var.availability-zone-az1
  map_public_ip_on_launch   = false
  tags = {
    Name = "private-subnet-rds-1"
  }
}

resource "aws_subnet" "subnet-privada-rds-2" {
  vpc_id                    = aws_vpc.vpc-e-commerce.id
  cidr_block                = var.subnet-privada-rds-2
  availability_zone         = var.availability-zone-az2
  map_public_ip_on_launch   = false
  tags = {
    Name = "private-subnet-rds-2"
  }
}

# Creación tabla de ruteo
resource "aws_route_table" "rt-publica" {
    vpc_id = aws_vpc.vpc-e-commerce.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igateway.id
    }
    tags = {
        Name = "rt-publica"
    }
}

# Asociar rt a subnet publica
resource "aws_route_table_association" "rt-publica-1" {
    subnet_id       = aws_subnet.subnet-publica-1.id
    route_table_id  = aws_route_table.rt-publica.id
}

resource "aws_route_table_association" "rt-publica-2" {
    subnet_id       = aws_subnet.subnet-publica-2.id
    route_table_id  = aws_route_table.rt-publica.id
}

# Az1
# Elastic ip para nat-gateway
resource "aws_eip" "eip-1" {
    domain = "vpc" # ip publica se reserva en el espacio del vpc
    tags = {
      Name = "eip-1"
    }
}

# Nat Gateway
resource "aws_nat_gateway" "nat-gateway-1" {
    allocation_id   = aws_eip.eip-1.id
    subnet_id       = aws_subnet.subnet-publica-1.id
    tags = {
      Name = "nat-gateway-1"
    }
}

resource "aws_route_table" "rt-privada-az1" {
    vpc_id = aws_vpc.vpc-e-commerce.id
    route {
        cidr_block      = "0.0.0.0/0"
        nat_gateway_id  = aws_nat_gateway.nat-gateway-1.id
    }
    tags = {
      Name = "rt-privada-az1"
    }
}

resource "aws_route_table_association" "rt-privada-1" {
    subnet_id       = aws_subnet.subnet-privada-1.id
    route_table_id  = aws_route_table.rt-privada-az1.id
}

resource "aws_route_table_association" "rt-privada-rds-1" {
    subnet_id       = aws_subnet.subnet-privada-rds-1.id
    route_table_id  = aws_route_table.rt-privada-az1.id
}

# Az2
resource "aws_eip" "eip-2" {
    domain = "vpc"
    tags = {
      Name = "eip-2"
    }
}

resource "aws_nat_gateway" "nat-gateway-2" {
    allocation_id   = aws_eip.eip-2.id
    subnet_id       = aws_subnet.subnet-publica-2.id
    tags = {
      Name = "nat-gateway-2"
    }
}

resource "aws_route_table" "rt-privada-az2" {
    vpc_id = aws_vpc.vpc-e-commerce.id
    route {
        cidr_block      = "0.0.0.0/0"
        nat_gateway_id  = aws_nat_gateway.nat-gateway-2.id
    }
    tags = {
      Name = "rt-privada-az2"
    }
}

resource "aws_route_table_association" "rt-privada-2" {
    subnet_id       = aws_subnet.subnet-privada-2.id
    route_table_id  = aws_route_table.rt-privada-az2.id
}

resource "aws_route_table_association" "rt-privada-rds-2" {
    subnet_id       = aws_subnet.subnet-privada-rds-2.id
    route_table_id  = aws_route_table.rt-privada-az2.id
}