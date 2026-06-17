
            resource "azurerm_storage_account" "sa_lastandardkpmgdemo1706" {
                name                     = "lastandardkpmgdemo1706sa"
                resource_group_name      = "rg-kpmg-pdp"
                location                 = "Central India"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }
            resource "azurerm_service_plan" "plan_la-standard-kpmg-demo-1706" {
                name                = "la-standard-kpmg-demo-1706-plan"
                location            = "Central India"
                resource_group_name = "rg-kpmg-pdp"
                os_type  = "Windows"
                sku_name = "WS1"
            }
            resource "azurerm_logic_app_standard" "logic_la-standard-kpmg-demo-1706" {
                name                       = "la-standard-kpmg-demo-1706"
                location                   = "Central India"
                resource_group_name        = "rg-kpmg-pdp"
                app_service_plan_id        = azurerm_service_plan.plan_la-standard-kpmg-demo-1706.id
                storage_account_name       = azurerm_storage_account.sa_lastandardkpmgdemo1706.name
                storage_account_access_key = azurerm_storage_account.sa_lastandardkpmgdemo1706.primary_access_key
                version = "~4"
            }