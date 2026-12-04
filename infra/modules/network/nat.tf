# Allocate a public Elastic IP for the NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name        = "shortly-${var.env_name}-nat-eip"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create a single NAT Gateway in the first public subnet
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public["0"].id

  depends_on = [aws_internet_gateway.main]

  tags = {
    Name        = "shortly-${var.env_name}-nat"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Create one route table for each private subnet
resource "aws_route_table" "private" {
  for_each = aws_subnet.private

  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "shortly-${var.env_name}-private-rt-${tonumber(each.key) + 1}"
    Project     = "Shortly"
    Environment = var.env_name
  }
}

# Route outbound internet traffic through the NAT Gateway
resource "aws_route" "private_nat" {
  for_each = aws_route_table.private

  route_table_id         = each.value.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main.id
}

# Associate each private subnet with its route table
resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[each.key].id
}