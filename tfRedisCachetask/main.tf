
# ==========================================
# VPC
# ==========================================

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "hvr-rds-redis-vpc"
  }
}

# ==========================================
# INTERNET GATEWAY
# ==========================================

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "hvr-igw"
  }
}

# ==========================================
# PUBLIC SUBNETS
# ==========================================

# PUBLIC SUBNET 1
resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "hvr-public-subnet-1"
  }
}

# PUBLIC SUBNET 2
resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "hvr-public-subnet-2"
  }
}

# PRIVATE SUBNET 1
resource "aws_subnet" "private_1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "hvr-private-subnet-1"
  }
}

# PRIVATE SUBNET 2
resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "hvr-private-subnet-2"
  }
}

# ==========================================
# PUBLIC ROUTE TABLE
# ==========================================

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "hvr-public-rt"
  }
}

resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}

# ==========================================
# PRIVATE ROUTE TABLE
# ==========================================

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "hvr-private-rt"
  }
}

resource "aws_route_table_association" "private_1" {
  subnet_id      = aws_subnet.private_1.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_2" {
  subnet_id      = aws_subnet.private_2.id
  route_table_id = aws_route_table.private.id
}

# ==========================================
# APPLICATION SECURITY GROUP
# ==========================================

resource "aws_security_group" "app_sg" {
  name   = "hvr-app-sg"
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "hvr-app-sg"
  }

# Allow SSH from anywhere
ingress {
  description = "Allow SSH access"
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
 # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

# ==========================================
# RDS SECURITY GROUP
# ==========================================

resource "aws_security_group" "rds_sg" {
  name   = "hvr-rds-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description     = "MySQL from application"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "hvr-rds-sg"
  }
}

# ==========================================
# REDIS SECURITY GROUP
# ==========================================

resource "aws_security_group" "redis_sg" {
  name   = "hvr-redis-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    description     = "Redis from application"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "hvr-redis-sg"
  }
}

resource "aws_instance" "hvrapp" {
    ami = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"
    tags = {
      Name = "hvrapp"
    }
    subnet_id = aws_subnet.public_1.id
    security_groups = [aws_security_group.app_sg.id]
    associate_public_ip_address = true
}
# ==========================================
# RDS SUBNET GROUP
# ==========================================

resource "aws_db_subnet_group" "main" {
  name = "hvr-db-subnet-group"

  subnet_ids = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  tags = {
    Name = "hvr-db-subnet-group"
  }
}

# ==========================================
# RDS MASTER
# ==========================================

resource "aws_db_instance" "master" {
  identifier = "hvr-mysql-master"

  engine         = "mysql"
  engine_version = "8.0"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "hvrdb"
  username = "admin"
  password = var.db_password
  port     = 3306

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false

  backup_retention_period = 1

  skip_final_snapshot = true

  tags = {
    Name = "hvr-mysql-master"
    Role = "Master"
  }
}

# ==========================================
# RDS READ REPLICA
# ==========================================

resource "aws_db_instance" "reader" {
  identifier = "hvr-mysql-reader"

  replicate_source_db = aws_db_instance.master.identifier

  instance_class = "db.t3.micro"

  publicly_accessible = false

  vpc_security_group_ids = [
    aws_security_group.rds_sg.id
  ]

  skip_final_snapshot = true
  deletion_protection = false

  tags = {
    Name = "hvr-mysql-reader"
    Role = "Read-Replica"
  }
}

# ==========================================
# REDIS SUBNET GROUP
# ==========================================

resource "aws_elasticache_subnet_group" "redis" {
  name = "hvr-redis-subnet-group"

  subnet_ids = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  description = "Private subnets for Redis"
}

# ==========================================
# REDIS CACHE
# ==========================================

resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = "hvr-redis-cache"

  description = "Redis cache for HVR application"

  engine         = "redis"
  node_type      = "cache.t3.micro"
  port           = 6379

  num_cache_clusters = 1

  subnet_group_name  = aws_elasticache_subnet_group.redis.name
  security_group_ids = [aws_security_group.redis_sg.id]

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  automatic_failover_enabled = false
  multi_az_enabled           = false

  apply_immediately = true
}
