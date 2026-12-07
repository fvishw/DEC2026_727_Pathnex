resource "aws_instance" "db-server" {
  ami = "ami-0abcd1234abcd1234"
  instance_type = "c5a.12xlarge"

  user_data = <<EOF
  #!/bin/bash
  yum install -y httpd
  systemctl start httpd
  EOF

  tags = {
    Name = "db-server"
  }
}