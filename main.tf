# Create VPC
resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_hostnames = true // it assign the dns
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Create Internet-gateway & attach to VPC
resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Use data source to get all availability zones in a region
data "aws_availability_zones" "availability_zone" {}

# Create public subnet in first availability zone
resource "aws_subnet" "public_subnet_az1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_az1_cidr
  availability_zone       = data.aws_availability_zones.availability_zone.names[0]
  map_public_ip_on_launch = true
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Create public subnet in Second availability zone
resource "aws_subnet" "public_subnet_az2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_az2_cidr
  availability_zone       = data.aws_availability_zones.availability_zone.names[1]
  map_public_ip_on_launch = true
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Create route table and add public route
resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = var.all_cidr
    gateway_id = aws_internet_gateway.internet_gateway.id
  }
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# associate public subnet az1 to public route table
resource "aws_route_table_association" "public_subnet_az1_rt" {
  subnet_id      = aws_subnet.public_subnet_az1.id
  route_table_id = aws_route_table.public_route_table.id
}

# associate public subnet az2 to public route table
resource "aws_route_table_association" "public_subnet_az2_rt" {
  subnet_id      = aws_subnet.public_subnet_az2.id
  route_table_id = aws_route_table.public_route_table.id
}

# Create Private app subnet in first availabitiy zone
resource "aws_subnet" "private_subnet_az1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_az1_cidr
  availability_zone       = data.aws_availability_zones.availability_zone.names[0]
  map_public_ip_on_launch = false
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Create Private app subnet in second availabitiy zone
resource "aws_subnet" "private_subnet_az2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_az2_cidr
  availability_zone       = data.aws_availability_zones.availability_zone.names[1]
  map_public_ip_on_launch = false
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

resource "aws_eip" "elastic_ip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.elastic_ip.id
  subnet_id     = aws_subnet.public_subnet_az1.id
  depends_on    = [aws_internet_gateway.internet_gateway]
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Creating a Route Table for the Nat Gateway!
resource "aws_route_table" "nat_route_table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = var.all_cidr
    nat_gateway_id = aws_nat_gateway.nat_gw.id
  }
  depends_on = [aws_nat_gateway.nat_gw]
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Creating an Route Table Association of the NAT Gateway route 
# Attach route table to first private subnet
resource "aws_route_table_association" "nat_route_table_association1" {
  subnet_id = aws_subnet.private_subnet_az1.id  #  First Private Subnet ID
  route_table_id = aws_route_table.nat_route_table.id
  depends_on = [aws_route_table.nat_route_table]
}

# Attach route table to second private subnet
resource "aws_route_table_association" "nat_route_table_association2" {
  subnet_id = aws_subnet.private_subnet_az2.id   #  Second Private Subnet ID
  route_table_id = aws_route_table.nat_route_table.id
  depends_on = [aws_route_table.nat_route_table]
}
