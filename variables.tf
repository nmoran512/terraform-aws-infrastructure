variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
  default     = 2

  validation {
    condition     = var.min_size >= 1
    error_message = "Minimum size must be at least 1."
  }
}

variable "max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 10
}

variable "environment" {
  description = "Infrastructure deployment environment"
  type        = string
  default     = "dev"
}

variable "enable_monitoring" {
  description = "Enable detailed EC2 monitoring"
  type        = bool
  default     = false
}