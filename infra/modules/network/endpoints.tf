# Retrieve the DynamoDB Gateway Endpoint service
data "aws_vpc_endpoint_service" "dynamodb" {
  service      = "dynamodb"
  service_type = "Gateway"
}

# Create a DynamoDB Gateway Endpoint
resource "aws_vpc_endpoint" "dynamodb" {
  vpc_id            = aws_vpc.main.id
  service_name      = data.aws_vpc_endpoint_service.dynamodb.service_name
  vpc_endpoint_type = "Gateway"

  route_table_ids = values(aws_route_table.private)[*].id

  tags = {
    Name        = "shortly-${var.env_name}-dynamodb-endpoint"
    Project     = "Shortly"
    Environment = var.env_name
  }
}