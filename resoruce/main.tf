provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "lab-manishsharma-7"       # Make sure this bucket name is globally unique
  tags = {
    Name        = "MySecureBucket"
    Environment = "Dev"
    Project     = "TerraformProject"
  }
}

resource "aws_s3_bucket_public_access_block" "my_bucket_public_access_block" {
  bucket = aws_s3_bucket.my_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
resource "aws_s3_object" "image" {
  bucket = aws_s3_bucket.my_bucket.id # Reference the bucket ID
  key    = "terraform.png" # Path in the bucket
  source = "terraform.png" # Local file path
}

