variable "env_name" {
  description = "Personal development environment name"
  type        = string
}

variable "aws_region" {
  description = "AWS region for the Shortly infrastructure"
  type        = string
  default     = "us-east-1"
}