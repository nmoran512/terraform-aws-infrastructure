provider "aws" {
  region = "us-east-2"
}

module "network" {
  source   = "./modules/vpc"
  cidr     = "10.0.0.0/16"
  vpc_name = "terraform_vpc2"
}



resource "aws_subnet" "public1" {
  vpc_id     = module.network.vpc_id
  cidr_block = "10.0.0.0/28"

  tags = {
    Name = "main"
  }
}

module "ec2_instance" {
instance_name = "terraform_lab_instance_3"
source        = "./modules/ec2"
subnet_id     = aws_subnet.public1.id
}