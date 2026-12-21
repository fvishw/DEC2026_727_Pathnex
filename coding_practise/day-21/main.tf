provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "app_server_key" {
  public_key = file("~/.ssh/fvishw.pub")
}

resource "aws_instance" "app_server" {
    instance_type = "c5i.xlarge"
    key_name = aws_key_pair.app_server_key.key_name
    ami = "ami-099720109477"
}