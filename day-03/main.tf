provider "aws"{
    region = "ap-south-1"
}

resource "aws_vpc" "neostream" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "main"
  }
}

resource "aws_security_group" "ssh" {
  name = "allow ssh from any where"
  description = "allow ssh from any where"
  vpc_id = aws_vpc.neostream.id
  
  ingress = {
    from_port = 22
    to_port = 22
    ip_protocol = "tcp"
    cidr_block = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_server" {
  ami = "ami-0abcd1234abcd1234"
  instance_type = "r5i.6xlarge"
  vpc_security_group_ids = [aws_security_group.ssh.id]

  tags = {
    Name = "web-server"
  }
}

