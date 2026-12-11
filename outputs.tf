output "instance_type" {
  description = "outputs the instance type used in the EC2 instance"
  value       = var.instance_type
}

output "asg_min_size" {
  description = "Outputs the Auto-scaling group's minimum size"
  value       = var.min_size
}

output "asg_max_size" {
  description = "Outpuuts the Auto-scaling group's maximum size"
  value       = var.max_size
}

output "environment" {
  description = "Outputs the environments used for the deployment"
  value       = var.environment
}

output "asg_name" {
  description = "Outputs the Auto-Scaling Group's name"
  value       = aws_autoscaling_group.terraform_autoscaling_group1.name
}

output "vpc_id" {
  description = "Outputs the VPC ID for the deployment"
  value       = module.network.vpc_id
}

output "subnet_ids" {
  description = "Outputs the subnet IDs used for the deployment"
  value       = aws_subnet.public1.id
}