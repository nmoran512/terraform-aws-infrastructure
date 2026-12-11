provider "aws" {
  region = "us-east-2"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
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

resource "aws_launch_template" "example" {
  name_prefix   = "terraform-lab-"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = var.ec2_instance_type
}

resource "aws_autoscaling_group" "terraform_autoscaling_group1" {
  launch_template {
    id      = aws_launch_template.example.id
    version = "$Latest"
  }

  vpc_zone_identifier = [aws_subnet.public1.id]

  min_size         = var.min_asg_size
  max_size         = var.max_asg_size
  desired_capacity = var.min_asg_size

  tag {
    key                 = "Name"
    value               = "Autoscaling Group Terraform Lab"
    propagate_at_launch = true
  }
}