resource "aws_vpc" "hvr_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "hvr_vpc"
    }
}

resource "aws_subnet" "hvr_subnet_1" {
    vpc_id = aws_vpc.hvr_vpc.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-east-1a"
    tags = {
        Name = "hvr_subnet_1"
    }
}

resource "aws_subnet" "hvr_subnet_2" {
    vpc_id = aws_vpc.hvr_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-east-1b"
    tags = {
        Name = "hvr_subnet_2"
    }
}

resource "aws_security_group" "hvr_sg" {
    name = "hvr_sg"
    description = "Security group for RDS"
    vpc_id = aws_vpc.hvr_vpc.id

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 3306
        to_port = 3306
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
        Name = "hvr_sg"
    }
}

resource "aws_db_subnet_group" "hvr_db_subnet_group" {
    name = "hvr_db_subnet_group"
    subnet_ids = [aws_subnet.hvr_subnet_1.id, aws_subnet.hvr_subnet_2.id]
    tags = {
        Name = "hvr_db_subnet_group"
    }
}

resource "aws_db_instance" "hvr_db_instance" {
    identifier = "hvr-db-instance"
    engine = "mysql"
    engine_version = "8.4.13"
    instance_class = "db.t4g.micro"
    allocated_storage = 20
    storage_type = "gp2"
    db_subnet_group_name = aws_db_subnet_group.hvr_db_subnet_group.name
    vpc_security_group_ids = [aws_security_group.hvr_sg.id]
    skip_final_snapshot = true
    username = "admin"
    password = "12345678"
    availability_zone = "us-east-1a"
    publicly_accessible = false
    backup_retention_period = 1
}

#read replica
resource "aws_db_instance" "hvr_db_read_replica" {
    identifier = "hvr-db-read-replica"
    engine = "mysql"
    engine_version = "8.4.13"
    instance_class = "db.t4g.micro"
    skip_final_snapshot = true
    availability_zone = "us-east-1b"
    publicly_accessible = false
    replicate_source_db = aws_db_instance.hvr_db_instance.identifier
}