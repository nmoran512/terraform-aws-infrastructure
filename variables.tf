variable "instance_type" {
  description = "Instance type to use for EC2 deployments"
  type        = string
  default     = "t3.micro"
}

variable "environment" {
  description = "Environment for deployment"
  type        = string
}


variable "project_name" {
  description = "What project is this deployment for?"
  type        = string
}

variable "team" {
  description = "What team is responsible for the deployment"
  type        = string
}
