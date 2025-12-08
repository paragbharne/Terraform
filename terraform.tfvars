# General Details
business_name       = "Devops10x"
environment         = "dev"
resource_group_name = "dev"
location            = "East US"


#vnet Details 

vnet_name          = "dev"
vnet_address_space = ["100.0.0.0/16"]

web_subnet_name    = "web_subnet"
web_subnet_address = ["100.0.0.0/18"]

bastion_subnet_address = ["100.0.64.0/18"]
bastion_subnet_name    = "public_subnet"

db_subnet_address = ["100.0.128.0/18"]
db_subnet_name    = "db_subnet"


app_subnet_address = ["100.0.192.0/18"]
app_subnet_name    = "app_subnet"

linux_vm_count = 2





