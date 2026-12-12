#VPC
resource "aws_vpc" "hvr" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
}

#public Subnet
resource "aws_subnet" "hvr-public-subnet" {
    vpc_id = aws_vpc.hvr.id
    cidr_block = var.public_subnet_cidr
    tags = {
        Name = var.public_subnet_name
    }
    availability_zone = var.availability_zone
}

#private Subnet
resource "aws_subnet" "hvr-private-subnet" {
    vpc_id = aws_vpc.hvr.id
    cidr_block = var.private_subnet_cidr
    tags = {
        Name = var.private_subnet_name
    }
    availability_zone = var.availability_zone
}

#Internet Gateway
resource "aws_internet_gateway" "hvr-igw" {
    vpc_id = aws_vpc.hvr.id
    tags = {
        Name = var.internet_gateway_name
    }
}

#public Route Table
resource "aws_route_table" "hvr-public-rt" {
    vpc_id = aws_vpc.hvr.id

    tags = {
        Name = var.public_route_table_name
    }

    route {
        cidr_block = var.public_route_cidr
        gateway_id = aws_internet_gateway.hvr-igw.id
    }
}

#public Route Table Association
resource "aws_route_table_association" "hvr-public-rt-association" {
    subnet_id = aws_subnet.hvr-public-subnet.id
    route_table_id = aws_route_table.hvr-public-rt.id
}

#security Group
resource "aws_security_group" "hvr-sg" {
    name = var.security_group_name
    description = "Allow SSH and HTTP"
    vpc_id = aws_vpc.hvr.id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [var.ssh_ingress_cidr]
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = [var.http_ingress_cidr]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [var.egress_cidr]
    }

    tags = {
        Name = var.security_group_name
    }
}

#public EC2 Instance
resource "aws_instance" "hvr-instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = aws_subnet.hvr-public-subnet.id
    security_groups = [aws_security_group.hvr-sg.id]
    tags = {
        Name = var.instance_name
    }
    associate_public_ip_address = true
}

#elastic IP for NAT Gateway
resource "aws_eip" "hvr-nat-eip" {
    domain = var.eip_domain
    tags = {
        Name = var.nat_eip_name
    }
}

#NAT Gateway
resource "aws_nat_gateway" "hvr-nat-gateway" {
    subnet_id = aws_subnet.hvr-public-subnet.id
    allocation_id = aws_eip.hvr-nat-eip.id
    tags = {
        Name = var.nat_gateway_name
    }
}

#private route table
resource "aws_route_table" "hvr-private-rt" {
    vpc_id = aws_vpc.hvr.id
    tags = {
        Name = var.private_route_table_name
    }
    route {
        cidr_block = var.private_route_cidr
        gateway_id = aws_nat_gateway.hvr-nat-gateway.id
    }
}

#private route table association
resource "aws_route_table_association" "hvr-private-rt-association" {
    subnet_id = aws_subnet.hvr-private-subnet.id
    route_table_id = aws_route_table.hvr-private-rt.id
}

#private EC2 Instance
resource "aws_instance" "hvr-private-instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = aws_subnet.hvr-private-subnet.id
    security_groups = [aws_security_group.hvr-sg.id]
    tags = {
        Name = var.private_instance_name
    }
    associate_public_ip_address = false
}