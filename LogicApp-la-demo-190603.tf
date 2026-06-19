
                resource "azurerm_storage_account" "sa_lademo190603" {
                    name                     = "lademo190603sa"
                    resource_group_name      = "rg-pdp"
                    location                 = "Central India"
                    account_tier             = "Standard"
                    account_replication_type = "LRS"
                }
                resource "azurerm_service_plan" "plan_la-demo-190603" {
                    name                = "la-demo-190603-plan"
                    location            = "Central India"
                    resource_group_name = "rg-pdp"
                    os_type  = "Windows"
                    sku_name = "WS1"
                }
                resource "azurerm_logic_app_standard" "logic_la-demo-190603" {
                    name                       = "la-demo-190603"
                    location                   = "Central India"
                    resource_group_name        = "rg-pdp"
                    app_service_plan_id        = azurerm_service_plan.plan_la-demo-190603.id
                    storage_account_name       = azurerm_storage_account.sa_lademo190603.name
                    storage_account_access_key = azurerm_storage_account.sa_lademo190603.primary_access_key
                    version = "~4"
                }
            