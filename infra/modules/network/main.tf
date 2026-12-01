# Retrieve available Availability Zones
data "aws_availability_zones" "available" {
  state = "available"
}

# Select two Availability Zones
locals {
  availability_zones = slice(
    data.aws_availability_zones.available.names, 0, 2
  )
}

# Create the VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "shortly-${var.env_name}-vpc"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create two public subnets
resource "aws_subnet" "public" {
  for_each = {
    for index, cidr in var.public_subnet_cidrs :
    tostring(index) => cidr
  }

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = local.availability_zones[tonumber(each.key)]
  map_public_ip_on_launch = false

  tags = {
    Name        = "shortly-${var.env_name}-public-${tonumber(each.key) + 1}"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create two private subnets
resource "aws_subnet" "private" {
  for_each = {
    for index, cidr in var.private_subnet_cidrs :
    tostring(index) => cidr
  }

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = local.availability_zones[tonumber(each.key)]
  map_public_ip_on_launch = false

  tags = {
    Name        = "shortly-${var.env_name}-private-${tonumber(each.key) + 1}"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create the Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "shortly-${var.env_name}-igw"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create the public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name        = "shortly-${var.env_name}-public-rt"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Associate both public subnets with the public route table
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}