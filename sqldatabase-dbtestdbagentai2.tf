
            resource "azurerm_mssql_server" "sqlserver_dbtestdbagentai2" {
            name                         = "dbtestdbagentai2-server"
            resource_group_name          = "rg-demo-terraform"
            location                     = "central india"
            version                      = "12.0"
            administrator_login          = "sqladmin"
            administrator_login_password = "Password@123456"
            }

            resource "azurerm_mssql_database" "sqldb_dbtestdbagentai2" {
            name      = "dbtestdbagentai2"
            server_id = azurerm_mssql_server.sqlserver_dbtestdbagentai2.id
            }
            