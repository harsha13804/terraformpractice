resource "aws_instance" "hvr" {
    ami = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"
    tags = {
      Name = "hvrapp"
    }
}