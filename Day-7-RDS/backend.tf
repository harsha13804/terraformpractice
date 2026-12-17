terraform {
  backend "s3" {
    bucket = "hvrrdsbucket"
    key    = "statelockfile/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}
