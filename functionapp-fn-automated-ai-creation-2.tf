
            resource "azurerm_service_plan" "asp_fn-automated-ai-creation-2" {
            name                = "fn-automated-ai-creation-2-plan"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            os_type             = "Windows"
            sku_name            = "Y1"
        }

        resource "azurerm_storage_account" "sa_fnautomatedaicreation2" {
            name                     = "fnautomatedaicreation2sa"
            resource_group_name      = "rg-demo-terraform"
            location                 = "East US"
            account_tier             = "Standard"
            account_replication_type = "LRS"
        }

        resource "azurerm_windows_function_app" "func_fn-automated-ai-creation-2" {
            name                = "fn-automated-ai-creation-2"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            service_plan_id     = azurerm_service_plan.asp_fn-automated-ai-creation-2.id

            storage_account_name       = azurerm_storage_account.sa_fnautomatedaicreation2.name
            storage_account_access_key = azurerm_storage_account.sa_fnautomatedaicreation2.primary_access_key

            site_config {
                application_stack {
                    dotnet_version = "v8.0"
                }
            }

            app_settings = {
                FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
            }
        }
        