resource "aws_vpc" "terraform_vpc" {
  cidr_block = var.cidr

  tags = {
    Name = var.vpc_name
  }
}