#Genric input variables for terraform configuration

#Business input Variabes
variable "business_name" {
  description = "Business division in the Orgnization"
  type        = string
  default     = "Devops10x"
}

#Envirnment variables
variable "environment" {
  description = "Environmen tvariables used as aprefix"
  default     = "dev"
  type        = string
}

#Azure resource group Name
variable "resource_group_name" {
  description = "Resource group Name"
  type        = string
  default     = "dev"
}

#Azure Location
variable "location" {
  description = "Azure reource location"
  type        = string
  default     = "East US"
}

variable "linux_vm_count" {
  description = "Number of Linux Virtual Machines to create"
  type        = number
  default     = 2
}