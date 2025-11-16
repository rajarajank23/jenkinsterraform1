provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "backend_bucket" {
  bucket        = var.backend_bucket_name
  force_destroy = true

  tags = {
    Name = "Terraform Backend Bucket"
  }
}

resource "aws_s3_bucket_versioning" "backend_bucket_versioning" {
  bucket = aws_s3_bucket.backend_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "backend_bucket_encryption" {
  bucket = aws_s3_bucket.backend_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}