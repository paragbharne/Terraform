# Virtual Network, Subnets and SNG

# VIrtual Network Resource
variable "vnet_name" {
  description = "name of the vnet"
  type        = string
  default     = "dev"
}

#Virtual Network Address space
variable "vnet_address_space" {
  description = "Address space of the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

#Subnet-1 Web Details 
variable "web_subnet_name" {
  description = "value of the subnet name"
  type        = string
  default     = "web-subnet"
}

variable "web_subnet_address" {
  description = "Address space of the web subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

#Subnet-2 App Details
variable "app_subnet_name" {
  description = "Name of the app subnet"
  type        = string
  default     = "app-subnet"
}

variable "app_subnet_address" {
  description = "Address space of the app subnet"
  type        = list(string)
  default     = ["10.0.2.0/24"]
}

#Subnet-3 DB Details
variable "db_subnet_name" {
  description = "Name of the db subnet"
  type        = string
  default     = "db-subnet"
}
variable "db_subnet_address" {
  description = "Address space of the db subnet"
  type        = list(string)
  default     = ["10.0.3.0/24"]
}

#Subnet-4 Bastine Details

variable "bastion_subnet_name" {
  description = "Name of the bastion subnet"
  type        = string
  default     = "AzureBastionSubnet"
}

variable "bastion_subnet_address" {
  description = "Address space of the bastion subnet"
  type        = list(string)
  default     = ["10.0.4.0/24"]
}
# --- IGNORE ---