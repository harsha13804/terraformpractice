module "dev_vpc" {
    source = "../../childmodule/vpc"
    cidr_block = "10.0.0.0/16"
    vpc_name = "hvr_vpc"

    public_subnet_cidr = "10.0.0.0/24"
    public_subnet_name = "public_subnet"

    rt_name = "hvr_rt"
    route_table_cidr = "0.0.0.0/0"

    internet_gateway = "hvr_ig"
}

module "dev_ec2" {
    source = "../../childmodule/ec2"
    ami = "ami-03bb220679d2049ac"
    instance_name = "hvr_app"
    instance_type = "t3.micro"
    public_subnet_id = module.dev_vpc.public_subnet_id
}