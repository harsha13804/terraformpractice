variable "region" {
    description = "Region"
    type = string
    default = ""
}

variable "vpc_cidr" {
    type = string
    default = ""
}

variable "vpc_name" {
    type = string
    default = ""
}

variable "ami" {
    type = string
    default = ""
}

variable "instance_type" {
    type = string
    default = ""
}

variable "instance_name" {
    type = string
    default = ""
}