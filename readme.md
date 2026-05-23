# Terraform AWS Route Table Module

A generic Terraform module to create Public and Private Route Tables
and associate them with subnets for 3-tier architecture.


## Usage

```hcl
module "route_table" {
  source  = "terraform-3am-apocalypse/route-table/aws"
  version = "1.0.0"

  vpc_id       = module.vpc.vpc_id
  project_name = "three-tier"
  environment  = "prod"

  internet_gateway_id = module.vpc.internet_gateway_id
  nat_gateway_ids     = module.nat_gateway.nat_gateway_ids

  public_subnet_ids      = module.subnet.public_subnet_ids
  private_app_subnet_ids = module.subnet.private_app_subnet_ids
  private_db_subnet_ids  = module.subnet.private_db_subnet_ids

  tags = {
    Project = "three-tier-architecture"
  }
}