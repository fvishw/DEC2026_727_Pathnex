resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_security_group" "public" {
  vpc_id = aws_vpc.main.id
  description = "allow port 80 from anywhere"

  ingress = {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_block = ["0.0.0.0/0"]
  }
  tags = {
    Name = "public-subnet"
    Owner = "fvishw"
  }
}