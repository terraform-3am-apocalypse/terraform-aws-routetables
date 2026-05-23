terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# ================================================
# PUBLIC ROUTE TABLE
# Handles traffic for Web Tier (Public Subnets)
# Routes internet traffic through Internet Gateway
# ================================================

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.internet_gateway_id
  }

  tags = merge(
    {
      Name        = "${var.project_name}-public-rt"
      Environment = var.environment
      Type        = "Public"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PUBLIC SUBNET ASSOCIATIONS ----------
# Attach each public subnet to public route table
resource "aws_route_table_association" "public" {
  count = length(var.public_subnet_ids)

  subnet_id      = var.public_subnet_ids[count.index]
  route_table_id = aws_route_table.public.id
}

# ================================================
# PRIVATE ROUTE TABLES
# One per AZ for High Availability
# Routes internet traffic through NAT Gateway
# App Tier + DB Tier both use private route tables
# ================================================

resource "aws_route_table" "private" {
  count  = length(var.nat_gateway_ids)
  vpc_id = var.vpc_id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = var.nat_gateway_ids[count.index]
  }

  tags = merge(
    {
      Name        = "${var.project_name}-private-rt-${count.index + 1}"
      Environment = var.environment
      Type        = "Private"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PRIVATE APP SUBNET ASSOCIATIONS ----------
# Attach each private app subnet to its own private route table
resource "aws_route_table_association" "private_app" {
  count = length(var.private_app_subnet_ids)

  subnet_id      = var.private_app_subnet_ids[count.index]
  route_table_id = aws_route_table.private[count.index].id
}

# ---------- PRIVATE DB SUBNET ASSOCIATIONS ----------
# Attach each private DB subnet to its own private route table
resource "aws_route_table_association" "private_db" {
  count = length(var.private_db_subnet_ids)

  subnet_id      = var.private_db_subnet_ids[count.index]
  route_table_id = aws_route_table.private[count.index].id
}