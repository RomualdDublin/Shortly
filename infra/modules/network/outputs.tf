output "vpc_id" {
  description = "ID of the Shortly VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = values(aws_subnet.public)[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = values(aws_subnet.private)[*].id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "availability_zones" {
  description = "Availability Zones used by the network"
  value       = local.availability_zones
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = aws_nat_gateway.main.id
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value       = values(aws_route_table.private)[*].id
}

output "dynamodb_endpoint_id" {
  description = "ID of the DynamoDB Gateway Endpoint"
  value       = aws_vpc_endpoint.dynamodb.id
}