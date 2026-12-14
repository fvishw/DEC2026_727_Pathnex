resource "aws_instance" "db_server" {
  ami = "ami-0abcd1234abcd1234"
  instance_type = "r5.2xlarge"

  tags = {
    Name = "DB-Server"
  }
}

output "db_server_public_ip" {
  value = aws_instance.db_server.public_ip
}

# output help us to get out print the output while apply or tf output cmd