
            resource "azurerm_service_plan" "asp" {
            name                = "fn-automated-ai-function-plan"
            location            = "EAST US"
            resource_group_name = "rg-demo-terrafor"
            os_type             = "Windows"
            sku_name            = "Y1"
        }

        resource "azurerm_storage_account" "sa" {
            name                     = "fnautomatedaifunctionsa"
            resource_group_name      = "rg-demo-terrafor"
            location                 = "EAST US"
            account_tier             = "Standard"
            account_replication_type = "LRS"
        }

        resource "azurerm_windows_function_app" "func" {
            name                = "fn-automated-ai-function"
            location            = "EAST US"
            resource_group_name = "rg-demo-terrafor"
            service_plan_id     = azurerm_service_plan.asp.id

            storage_account_name       = azurerm_storage_account.sa.name
            storage_account_access_key = azurerm_storage_account.sa.primary_access_key

            site_config {
                application_stack {
                    dotnet_version = "v8.0"
                }
            }

            app_settings = {
                FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
            }
        }
        