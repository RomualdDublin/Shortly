output "vpc_id" {
  description = "ID of the Shortly VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.network.private_subnet_ids
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = module.network.nat_gateway_id
}

output "dynamodb_endpoint_id" {
  description = "ID of the DynamoDB Gateway Endpoint"
  value       = module.network.dynamodb_endpoint_id
}