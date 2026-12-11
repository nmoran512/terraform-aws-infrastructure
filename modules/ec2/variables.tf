variable "instance_name" {
  description = "Name of the instance"
  type        = string
}

variable "type_instance" {
  description = "Type of instance for EC2"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet ID to assign the EC2"
  type        = string
}