terraform {
  backend "s3" {
    bucket = "hvrtfbucketstatelock"
    key    = "statelockfile/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}
