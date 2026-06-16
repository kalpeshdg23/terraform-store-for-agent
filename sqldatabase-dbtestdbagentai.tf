
            resource "azurerm_mssql_server" "sqlserver_dbtestdbagentai" {
            name                         = "dbtestdbagentai-server"
            resource_group_name          = "rg-demo-terraform"
            location                     = "central india"
            version                      = "12.0"
            administrator_login          = "sqladmin"
            administrator_login_password = "Password@123456"
            }

            resource "azurerm_mssql_database" "sqldb_dbtestdbagentai" {
            name      = "dbtestdbagentai"
            server_id = azurerm_mssql_server.sqlserver_dbtestdbagentai.id
            }
            