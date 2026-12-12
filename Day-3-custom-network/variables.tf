variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}
 variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
  default     = "hvr-vpc"
}

variable "public_subnet_cidr" {
  description = "The CIDR block for the public subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "public_subnet_name" {
  description = "The name of the public subnet"
  type        = string
  default     = "hvr-public-subnet"
}

variable "availability_zone" {
  description = "The availability zone for the subnet"
  type        = string
  default     = "us-east-1a"
}

variable "private_subnet_cidr" {
  description = "The CIDR block for the private subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_name" {
  description = "The name of the private subnet"
  type        = string
  default     = "hvr-private-subnet"
}

variable "internet_gateway_name" {
  description = "The name of the internet gateway"
  type        = string
  default     = "hvr-igw"
}

variable "public_route_table_name" {
  description = "The name of the public route table"
  type        = string
  default     = "hvr-public-rt"
}

variable "public_route_cidr" {
  description = "The CIDR block for the public route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "security_group_name" {
  description = "The name of the security group"
  type        = string
  default     = "hvr-sg"
}

variable "ssh_ingress_cidr" {
  description = "The CIDR block for SSH ingress"
  type        = string
  default     = "0.0.0.0/0"
}

variable "http_ingress_cidr" {
  description = "The CIDR block for HTTP ingress"
  type        = string
  default     = "0.0.0.0/0"
}

variable "egress_cidr" {
  description = "The CIDR block for egress"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
  default     = "ami-00be561c77abfcb70"
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "The name of the EC2 instance"
  type        = string
  default     = "hvr-instance"
}

variable "nat_eip_name" {
  description = "The name of the Elastic IP"
  type        = string
  default     = "hvr-nat-eip"
}

variable "eip_domain" {
  description = "The domain for the Elastic IP"
  type        = string
  default     = "vpc"
}

variable "nat_gateway_name" {
  description = "The name of the NAT Gateway"
  type        = string
  default     = "hvr-nat-gateway"
}

variable "private_route_table_name" {
  description = "The name of the private route table"
  type        = string
  default     = "hvr-private-rt"
}

variable "private_route_cidr" {
  description = "The CIDR block for the private route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "private_instance_name" {
  description = "The name of the private EC2 instance"
  type        = string
  default     = "hvr-private-instance"
}