terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# ---------- PUBLIC ROUTE TABLE ----------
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
resource "aws_route_table_association" "public" {
  for_each = var.public_subnet_ids

  subnet_id      = each.value
  route_table_id = aws_route_table.public.id
}

# ---------- PRIVATE ROUTE TABLES ----------
# One per NAT Gateway
resource "aws_route_table" "private" {
  for_each = var.nat_gateway_ids
  vpc_id   = var.vpc_id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = each.value
  }

  tags = merge(
    {
      Name        = "${var.project_name}-private-rt-${each.key}"
      Environment = var.environment
      Type        = "Private"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PRIVATE SUBNET ASSOCIATIONS ----------
resource "aws_route_table_association" "private" {
  for_each = var.private_subnet_ids

  subnet_id      = each.value
  route_table_id = aws_route_table.private[each.key].id
}