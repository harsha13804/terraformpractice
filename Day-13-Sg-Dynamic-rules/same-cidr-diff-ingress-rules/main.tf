provider "aws" {
    region = "us-east-1"
}


### common cidr different ports 
# resource "aws_security_group" "example-1" {
#   name        = "example-sg-1"
#   description = "Example security group"
#   vpc_id      = "vpc-0bd9d27c3454f6011" # Replace with your VPC ID
#   tags = {
#     Name = "hvrsg-1"
#   }

#   ingress = [
    
#     for port in [22, 80, 443, 8080, 9000, 3000, 8082, 8081, 3306, 5000, 3369] : {
#       description      = "inbound rules"
#       from_port        = port
#       to_port          = port
#       protocol         = "tcp"
#       cidr_blocks      = ["0.0.0.0/0"]
#       ipv6_cidr_blocks = []
#       prefix_list_ids  = []
#       security_groups  = []
#       self             = false
#     }
#   ]


#  egress = [
#   {
#     description      = "outbound rules"
#     from_port        = 0
#     to_port          = 0
#     protocol         = "-1"
#     cidr_blocks      = ["0.0.0.0/0"]
#     ipv6_cidr_blocks = []
#     prefix_list_ids  = []
#     security_groups  = []
#     self             = false
#   }
# ]
# }

## example-2 Keep port as constent and pass multiple CIDR

# resource "aws_security_group" "example-2" {
#     name        = "example-sg-1"
#     description = "Example security group"
#     vpc_id      = "vpc-0bd9d27c3454f6011" # Replace with your VPC ID
#     tags = {
#         Name = "hvrsg-2"
#     }
#     ingress = [
    
#     for cidr in ["0.0.0.0/0", "192.168.1.0/24", "172.16.0.0/16", "10.0.0.0/16"] : {
#       description      = "inbound rules"
#       from_port        = 80
#       to_port          = 80
#       protocol         = "tcp"
#       cidr_blocks      = [cidr]
#       ipv6_cidr_blocks = []
#       prefix_list_ids  = []
#       security_groups  = []
#       self             = false
#     }
#   ]


#  egress {
#     description      = "outbound rules"
#     from_port        = 0
#     to_port          = 0
#     protocol         = "-1"
#     cidr_blocks      = ["0.0.0.0/0"]
#   }
  
# }

## example-3 Keep individual port for individual CIDR
# resource "aws_security_group" "example-3" {
#   name        = "example-sg-3"
#   description = "Example security group"
#   vpc_id      = "vpc-0bd9d27c3454f6011"

#   tags = {
#     Name = "hvrsg-3"
#   }

#   ingress = [
#     for rule in [
#       { port = 22,   cidr = "10.0.0.0/16" },
#       { port = 80,   cidr = "192.168.1.0/24" },
#       { port = 443,  cidr = "172.16.0.0/16" },
#       { port = 8080, cidr = "10.0.1.0/24" },
#       { port = 3306, cidr = "10.0.2.0/24" }
#     ] : {
#       description = "Individual port and CIDR"
#       from_port   = rule.port
#       to_port     = rule.port
#       protocol    = "tcp"
#       cidr_blocks = [rule.cidr]
#       ipv6_cidr_blocks = []
#       prefix_list_ids  = []
#       security_groups  = []
#       self = false
#     }
#   ]

#   egress {
#     description = "outbound rules"
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
# }