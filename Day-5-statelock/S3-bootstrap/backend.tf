terraform {
  backend "s3" {
    bucket = "hvrtfbucketcreation"
    key    = "backendstatelock/terraform.tfstate"
    region = "us-east-1"
  }
}
