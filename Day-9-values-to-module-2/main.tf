module "hvr" {
    source = "../Day-9-module"
    region = "us-east-1"
    ami = "ami-03bb220679d2049ac"
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "hvr_vpc_1"
    instance_name = "hvr_app_1"
    instance_type = "t3.micro"
}