locals {
  name_prefix          = "${var.project_name}-${var.environment}"
  asg_name             = "${local.name_prefix}-asg"
  launch_template_name = "${local.name_prefix}-lt"
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = var.project_name
    Team        = var.team
  }
}