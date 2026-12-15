resource "aws_s3_bucket" "name" {
    bucket = "hvrtfbucketstatelock"
}

resource "aws_s3_bucket_versioning" "versioning" {
    bucket = aws_s3_bucket.name.id
    versioning_configuration {
        status = "Enabled"
    }
}