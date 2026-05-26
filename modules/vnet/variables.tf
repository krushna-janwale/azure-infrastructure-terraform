variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "environment" { type = string }
variable "project_name" { type = string }
variable "vnet_address_space" { type = list(string) }
variable "subnets" { type = map(string) }
variable "tags" { type = map(string) default = {} }
