resource "aws_vpc" "hvr_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "hvr_vpc"
    }
}

resource "aws_subnet" "hvr_subnet" {
    vpc_id = aws_vpc.hvr_vpc.id
    cidr_block = "10.0.0.0/24"
    tags = {
        Name = "hvr_subnet"
    }
}

resource "aws_internet_gateway" "hvr_igw" {
    vpc_id = aws_vpc.hvr_vpc.id
    tags = {
        Name = "hvr_igw"
    }
}

resource "aws_subnet" "hvr_subnet2" {
    vpc_id = aws_vpc.hvr_vpc.id
    cidr_block = "10.0.1.0/24"
    tags = {
        Name = "hvr_subnet2"
    }
}

resource "aws_sns_topic" "hvr_sns_topic" {
    name = "hvr_sns_topic"
}