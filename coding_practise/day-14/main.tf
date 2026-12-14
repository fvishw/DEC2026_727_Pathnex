provider "aws" {
  region = "ap-south-1"
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = {
    Name = "main"
    Env = "dev"
  }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "main"
    Env = "dev"
  }
}


resource "aws_route_table" "public_table" {
  vpc_id = aws_subnet.public.id
  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
   tags = {
    Name = "public-route-table"
    Env = "dev"
  }
}
resource "aws_route_table_association" "public" {
    subnet_id = aws_subnet.public.id
    route_table_id =  aws_route_table.public_table.id 
}

resource "aws_instance" "web_server" {
  instance_type = "t3.micro"
  ami = "xyx"
  
}