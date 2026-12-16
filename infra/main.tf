terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"
}

resource "aws_s3_bucket" "fintech_storage" {
  bucket = "fintech-demo-storage-2026-unique"

  tags = {
    Name        = "Fintech Storage"
    Environment = "Demo"
    Project     = "Fintech DevOps Assessment"
  }
}

resource "aws_s3_bucket_versioning" "fintech_versioning" {
  bucket = aws_s3_bucket.fintech_storage.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "fintech_security" {
  bucket = aws_s3_bucket.fintech_storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}