resource "aws_vpc" "name" {
    cidr_block = var.vpc_cidr_id
    tags = {
        Name = var.vpc_name
    }
}