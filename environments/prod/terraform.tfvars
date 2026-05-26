environment        = "prod"
project_name       = "azureinfra"
location           = "East US"
vnet_address_space = ["10.1.0.0/16"]
vm_size            = "Standard_D4s_v3"
admin_username     = "azureadmin"
tenant_id          = "your-tenant-id-here"

subnets = {
  "app-subnet"  = "10.1.1.0/24"
  "db-subnet"   = "10.1.2.0/24"
  "mgmt-subnet" = "10.1.3.0/24"
}
