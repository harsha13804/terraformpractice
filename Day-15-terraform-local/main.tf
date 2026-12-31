

# locals {
#     instance_type = "t3.micro"
#     ami_id = "ami-03bb220679d2049ac"
#     instance_name = "example-instance"
    
# }



# resource "aws_instance" "example" {
#   ami           = local.ami_id
#   instance_type = local.instance_type

#   tags = {
#     Name = local.instance_name
#   }
# }







locals {
  environment = "dev"

  instance_type = {
    dev  = "t3.micro"
    test = "t3.micro"
    
  }

  ami_id = {
    dev  = "ami-03bb220679d2049ac"
    test = "ami-03bb220679d2049ac"
  }

  tags = {
    dev = "local-dev-instance"
    test = "local-test-instance"
  }
}

resource "aws_instance" "example" {
  ami           = local.ami_id[local.environment]
  instance_type = local.instance_type[local.environment]

  tags = {
    Name = local.tags[local.environment]
    Environment = local.environment
  }
}