variable "region" {
    description = "AWS Region"
    type = string
    default = ""
}

variable "vpc_cidr_id" {
    description = "cidr id"
    type = string
    default = ""  
}

variable "vpc_name" {
    description = "Name of vpc"
    type =  string
    default = ""
}