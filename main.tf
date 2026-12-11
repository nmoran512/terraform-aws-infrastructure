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
resource "aws_security_group" "instance" {
  name   = "terraform-example-instance"
  vpc_id = module.network.vpc_id
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "example" {
  ami                         = "ami-0fb653ca2d3203ac1"
  subnet_id                   = aws_subnet.public1.id
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.instance.id]
  user_data                   = <<-EOF
 #!/bin/bash
 echo "Hello, World" > index.xhtml
 nohup busybox httpd -f -p 8080 &
 EOF
  user_data_replace_on_change = true
  tags = {
    Name = "terraform-example"
  }
}