resource "aws_vpc" "hvr_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "hvr-vpc"
    }
}

resource "aws_instance" "hvr_instance" {
    ami = "ami-077b05da33b42e8ba"
    instance_type = "t3.micro"
    tags = {
        Name = "hvr-instance"
    }
}

resource "aws_security_group" "hvr-sg" {
    name = "hvr-sg"
    description = "Allow SSH and HTTP"
    vpc_id = aws_vpc.hvr_vpc.id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "hvr-sg"
    }
}