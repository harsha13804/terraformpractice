provider "aws" {
    region = "us-east-1"
}

resource "aws_s3_bucket" "name" {
    bucket = "hvrrdsbucket"
}

resource "aws_s3_bucket_versioning" "versioning" {
    bucket = aws_s3_bucket.name.id
    versioning_configuration {
        status = "Enabled"
    }
}