provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "jump_server_key" {
  key_name = "jump_server_key"
  public_key = file("~/.ssh/fvishw.pub")
}

resource "aws_instance" "web_server" {
  ami = "ami-0abcd1234abcd1234"
  instance_type = "c6i.8xlarge"
  key_name = aws_key_pair.jump_server_key.key_name

  tags = {
    Name = "web-server"
  }
}