module "s3_bucket" {
  source = "terraform-aws-modules/s3-bucket/aws"

  bucket = "my-s3-bucket-terraform-module-official"
  acl    = "private"

  control_object_ownership = true
  object_ownership         = "ObjectWriter"

  versioning = {
    enabled = true
  }
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "my-vpc"
  cidr = "10.0.0.0/16"

  tags = {
    Terraform = "true"
    Environment = "dev"
  }
}

module "hvr" {
    source = "github.com/harsha13804/terraformpractice/Day-9-module"

    vpc_cidr = "10.0.0.0/16"
    vpc_name = "hvr_vpc"
    ami = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"
    instance_name = "hvr"
}