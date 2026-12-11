variable "cidr" {
  description = "Declares the CIDR range for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name for the VPC name"
  type        = string
  default     = "terraform-lab-vpc"
}