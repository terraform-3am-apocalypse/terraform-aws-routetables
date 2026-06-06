variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "internet_gateway_id" {
  description = "Internet Gateway ID for public route table"
  type        = string
}

variable "nat_gateway_ids" {
  description = "Map of NAT Gateway IDs for private route tables"
  type        = map(string)
  default     = {}
}

# ================================================
# GENERIC SUBNET ASSOCIATIONS
# User defines which subnets go to which route table
# ================================================

variable "public_subnet_ids" {
  description = "Map of public subnet IDs to associate with public route table"
  type        = map(string)
  default     = {}
}

variable "private_subnet_ids" {
  description = "Map of private subnet IDs to associate with private route tables"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}