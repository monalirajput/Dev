resource "aws_vpc" "myvpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "my-vpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.public-subnet-cidr
  availability_zone       = var.avalibility-zone[0]
  map_public_ip_on_launch = true
  tags = {
    Name = "my-public-subnet"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.private-subnet-cidr
  availability_zone       = var.avalibility-zone[1]
  map_public_ip_on_launch = false
  tags = {
    Name = "my-private-subnet"
  }
}
resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id
  tags = {
    Name = "my-igw"
  }
}
#resource "aws_route_table" "myroute" {
#   vpc_id = aws_vpc.myvpc.id
#   route {
#   cidr_block = "0.0.0.0/0"
#   gateway_id = aws_internet_gateway.myigw.id
#  }
#}
resource "aws_default_route_table" "mydefault" {
  default_route_table_id = aws_vpc.myvpc.default_route_table_id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }
  tags = {
    Name = "my-default-route-table"
  }
}
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_default_route_table.mydefault.id
}
resource "aws_instance" "myec5" {
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone      = local.availability_zone
  subnet_id              = aws_subnet.public_subnet.id
}