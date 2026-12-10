resource "aws_vpc" "neostream" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support = true
}


resource "aws_subnet" "public" {
  vpc_id = aws_vpc.neostream.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.neostream.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.neostream.id

  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
}
resource "aws_route_table_association" "public_rt" {
  route_table_id = aws_route_table.public.id
  subnet_id = aws_subnet.public.id
}
