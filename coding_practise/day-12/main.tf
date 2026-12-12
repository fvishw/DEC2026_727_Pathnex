resource "aws_db_instance" "neostream_rds" {
  instance_class = "db.t3.micro"
  allocated_storage = 20
  engine = "mysql"
  username = "fvishw"
  password = "root"
  skip_final_snapshot = true
}