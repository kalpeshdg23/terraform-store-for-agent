
            resource "azurerm_service_plan" "asp_fn-demo-ai-agent-1706" {
            name                = "fn-demo-ai-agent-1706-plan"
            location            = "Central India"
            resource_group_name = "rg-demo-terraform"
            os_type             = "Windows"
            sku_name            = "Y1"
        }

        resource "azurerm_storage_account" "sa_fndemoaiagent1706" {
            name                     = "fndemoaiagent1706sa"
            resource_group_name      = "rg-demo-terraform"
            location                 = "Central India"
            account_tier             = "Standard"
            account_replication_type = "LRS"
        }

        resource "azurerm_windows_function_app" "func_fn-demo-ai-agent-1706" {
            name                = "fn-demo-ai-agent-1706"
            location            = "Central India"
            resource_group_name = "rg-demo-terraform"
            service_plan_id     = azurerm_service_plan.asp_fn-demo-ai-agent-1706.id

            storage_account_name       = azurerm_storage_account.sa_fndemoaiagent1706.name
            storage_account_access_key = azurerm_storage_account.sa_fndemoaiagent1706.primary_access_key

            site_config {
                application_stack {
                    dotnet_version = "v8.0"
                }
            }

            app_settings = {
                FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
            }
        }
        