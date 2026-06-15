
            resource "azurerm_service_plan" "asp_fn-automated-ai-creation" {
            name                = "fn-automated-ai-creation-plan"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            os_type             = "Windows"
            sku_name            = "Y1"
        }

        resource "azurerm_storage_account" "sa_fnautomatedaicreation" {
            name                     = "fnautomatedaicreationsa"
            resource_group_name      = "rg-demo-terraform"
            location                 = "East US"
            account_tier             = "Standard"
            account_replication_type = "LRS"
        }

        resource "azurerm_windows_function_app" "func_fn-automated-ai-creation" {
            name                = "fn-automated-ai-creation"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            service_plan_id     = azurerm_service_plan.asp_fn-automated-ai-creation.id

            storage_account_name       = azurerm_storage_account.sa_fnautomatedaicreation.name
            storage_account_access_key = azurerm_storage_account.sa_fnautomatedaicreation.primary_access_key

            site_config {
                application_stack {
                    dotnet_version = "v8.0"
                }
            }

            app_settings = {
                FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
            }
        }
        