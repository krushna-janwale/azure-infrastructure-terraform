resource "random_password" "sql_admin" {
  length           = 20
  special          = true
  override_special = "!#$%"
}

resource "azurerm_key_vault_secret" "sql_password" {
  name         = "${var.project_name}-${var.environment}-sql-password"
  value        = random_password.sql_admin.result
  key_vault_id = var.key_vault_id
}

resource "azurerm_mssql_server" "main" {
  name                         = "${var.project_name}-${var.environment}-sqlserver"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = "sqladmin"
  administrator_login_password = random_password.sql_admin.result
  minimum_tls_version          = "1.2"
  tags                         = var.tags

  azuread_administrator {
    login_username = "AzureAD Admin"
    object_id      = data.azurerm_client_config.current.object_id
  }
}

data "azurerm_client_config" "current" {}

resource "azurerm_mssql_database" "main" {
  name         = "${var.project_name}-${var.environment}-db"
  server_id    = azurerm_mssql_server.main.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  sku_name     = var.environment == "prod" ? "S2" : "S0"
  tags         = var.tags
}

resource "azurerm_mssql_firewall_rule" "deny_public" {
  name             = "deny-public-access"
  server_id        = azurerm_mssql_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
