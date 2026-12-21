resource "aws_vpc" "name" {
    cidr_block = var.vpc_cidr
    tags = {
      Name = var.vpc_name 
    }
}

resource "aws_instance" "name" {
    ami = var.ami
    instance_type = var.instance_type
    tags = {
      Name = var.instance_name
    }
}