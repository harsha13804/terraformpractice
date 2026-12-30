variable "name" {
    type = list(string)
    default = ["dev", "test", "prod"]
  
}



resource "aws_instance" "name" {
    ami           = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"
    for_each = toset(var.name)

    tags = {
        Name = each.key
    }
  
}