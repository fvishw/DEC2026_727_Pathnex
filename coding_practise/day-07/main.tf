provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "web_server_key" {
  key_name = "web"
  public_key = file("~/.ssh/fvishw.pub")
}

resource "aws_instance" "web_server" {
  ami = "ami-1242134234"
  instance_type = "c5i.6xlarge"
  key_name = aws_key_pair.web_server_key.key_name
  
  tags = {
    Name = "web-server"
    Owner = "fvishw"
    Project = "neostream"
  }
}