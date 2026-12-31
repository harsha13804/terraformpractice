# resource "aws_instance" "dev" {
# ami = "ami-03bb220679d2049ac"
# instance_type = "t3.micro"
# provider = aws.dev #calling the dev provider defined with alias veera-dev
  
# }

resource "aws_instance" "default" {
ami = "ami-03bb220679d2049ac"
instance_type = "t3.micro"
tags = {
  Name = "default-ec2"
}
provider = aws.default #calling the default provider defined with alias veera-default
}

# resource "aws_instance" "test" {
#     ami = "ami-03bb220679d2049ac"
#     instance_type = "t3.micro"
#     provider = aws.test
# }

# resource "aws_instance" "prod" {
#     ami = "ami-03bb220679d2049ac"
#     instance_type = "t3.micro"
#     provider = aws.prod
# }