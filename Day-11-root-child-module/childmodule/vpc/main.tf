resource "aws_vpc" "name" {
    cidr_block = var.cidr_block

    tags = {
      Name = var.vpc_name
    }
}

resource "aws_subnet" "name" {
  vpc_id = aws_vpc.name.id
  cidr_block = var.public_subnet_cidr

  tags = {
    Name = var.public_subnet_name
  }
}

resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name = var.internet_gateway
  }
}

resource "aws_route_table" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name = var.rt_name
  }
  route {
    cidr_block = var.route_table_cidr 
    gateway_id = aws_internet_gateway.name.id
  }
}

resource "aws_route_table_association" "name" {
  subnet_id = aws_subnet.name.id
  route_table_id = aws_route_table.name.id
}