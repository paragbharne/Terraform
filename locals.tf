# Define local values in terraform 
locals {
  owners = var.business_name
  environment = var.environment
  # resource_name_prefix = "${var.business_name}-${var.environment}"
  resource_name_prefix = "${var.business_name}" 
  common_tags = {
    Owner       = local.owners
    Environment = local.environment
  }
  
}