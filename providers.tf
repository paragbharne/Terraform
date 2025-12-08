#Terraform block
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.64.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.55.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5.1"
    }
  }
}


#Provider block
provider "azurerm" {
  features {}
}

provider "random" {

}