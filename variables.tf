variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# ---------- IGW AND NAT GW ----------
variable "internet_gateway_id" {
  description = "ID of the Internet Gateway (for public route table)"
  type        = string
}

variable "nat_gateway_ids" {
  description = "List of NAT Gateway IDs (for private route tables)"
  type        = list(string)
}

# ---------- SUBNET IDS ----------
variable "public_subnet_ids" {
  description = "List of public subnet IDs to associate with public route table"
  type        = list(string)
}

variable "private_app_subnet_ids" {
  description = "List of private app subnet IDs to associate with private route table"
  type        = list(string)
}

variable "private_db_subnet_ids" {
  description = "List of private DB subnet IDs to associate with private route table"
  type        = list(string)
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}