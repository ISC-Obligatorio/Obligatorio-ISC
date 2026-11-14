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

    #-- COMPLETAR
    vpc_security_group_ids = [] 

    #-- COMPLETAR
    user_data = base64decode(<<-EOF
    #!bin/bash


    EOF
    )
}