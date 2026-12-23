resource "aws_instance" "web_server" {
  ami = "abc-xyz"
  instance_type = "t3.small"
}

resource "aws_eip" "pathnex-EIP" {
    instance = aws_instance.web_server.id
    tags = {
        Name = "pathnex-EIP"
    }
}
