
            resource "azurerm_storage_account" "sa_lapdp1906" {
                name                     = "lapdp1906sa"
                resource_group_name      = "rg-pdp"
                location                 = "East US"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }
            resource "azurerm_service_plan" "plan_la-pdp-1906" {
                name                = "la-pdp-1906-plan"
                location            = "East US"
                resource_group_name = "rg-pdp"
                os_type  = "Windows"
                sku_name = "WS1"
            }
            resource "azurerm_logic_app_standard" "logic_la-pdp-1906" {
                name                       = "la-pdp-1906"
                location                   = "East US"
                resource_group_name        = "rg-pdp"
                app_service_plan_id        = azurerm_service_plan.plan_la-pdp-1906.id
                storage_account_name       = azurerm_storage_account.sa_lapdp1906.name
                storage_account_access_key = azurerm_storage_account.sa_lapdp1906.primary_access_key
                version = "~4"
            }