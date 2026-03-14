terraform {

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.28.0"
    }
  }

  required_version = "~> 1.1.9"
}

provider "aws" {
  # Configuration options
  region = "ca-central-1"
}

resource "aws_s3_bucket" "default" {
  # bucket = "my-tf-test-bucket-nhnvrr"

  # tags = {
  #   Name        = "My bucket"
  #   Environment = "Dev"
  # }
}

resource "aws_s3_object" "object" {
  bucket = aws_s3_bucket.default.id
  key    = "myfile.txt"
  source = "myfile.txt"

  etag = filemd5("myfile.txt")
}
