variable "ec2_instance_type" {
  description = "The instance type used for the EC2 instance"
  type        = string
}

variable "min_asg_size" {
  description = "Minimum desired size for autoscaling groups"
  type        = number
}

variable "max_asg_size" {
  description = "Maximum desired instance size for the auto-scaling group"
  type        = number
}
