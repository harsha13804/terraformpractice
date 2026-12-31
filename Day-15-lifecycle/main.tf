resource "aws_instance" "test" {
    ami = "ami-0a0081a88111d4715"
    instance_type = "t3.micro"
    
  tags = {
    Name = "hvr"
  }

  lifecycle {
    create_before_destroy = true    #this attribute will create the new object first and then destroy the old one
  }

#   lifecycle {
#   prevent_destroy = true    #Terraform will error when it attempts to destroy a resource when this is set to true:
# }

#   lifecycle {
#     ignore_changes = [tags,] #This means that Terraform will never update the object but will be able to create or destroy it.
#   }
}