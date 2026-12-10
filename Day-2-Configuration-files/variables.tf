variable "vpc_cidr" {
    description = "The CIDR block for the VPC"
    default     = "10.0.0.0/16"
    type = string
}

variable "vpc_name" {
    description = "The name of the VPC"
    default     = "hvr-vpc"
    type = string
}

variable "subnet_cidr" {
    description = "The CIDR block for the subnet"
    default     = "10.0.0.0/24"
    type = string
}

variable "subnet_name" {
    description = "The name of the subnet"
    default     = "hvr-subnet1"
    type = string
}