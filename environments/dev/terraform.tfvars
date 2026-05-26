environment        = "dev"
project_name       = "azureinfra"
location           = "East US"
vnet_address_space = ["10.0.0.0/16"]
vm_size            = "Standard_B2s"
admin_username     = "azureadmin"
tenant_id          = "your-tenant-id-here"

subnets = {
  "app-subnet"  = "10.0.1.0/24"
  "db-subnet"   = "10.0.2.0/24"
  "mgmt-subnet" = "10.0.3.0/24"
}
