resource "aws_vpc" "neostream-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "neostream-vpc"
    Env = "dev"
  }
}
resource "aws_internet_gateway" "neostream-igw" {
  vpc_id = aws_vpc.neostream-vpc.id
}