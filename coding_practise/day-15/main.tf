provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "devops-bucket" {
    bucket = "devops-bucket"
    tags = {
        Name = "devops-bucket"
    }
}