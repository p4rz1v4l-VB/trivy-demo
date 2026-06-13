// Example Terraform file showing an insecure S3 bucket (demo only)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "public_bucket" {
  bucket = "trivy-demo-public-bucket-12345"
  acl    = "public-read"

  tags = {
    Name = "trivy-demo-public-bucket"
  }
}
