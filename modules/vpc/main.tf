resource "aws_vpc" "vpc_module" {
  cidr_block = var.cidr_bloc

  tags = {
    "Name"   = var.name
    "Source" = "VPC Modules"
    "Team"   = var.team
  }
}