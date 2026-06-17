
            resource "azurerm_service_plan" "asp_fn-prem-eastus-1706" {
            name                = "fn-prem-eastus-1706-plan"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            os_type             = "Windows"
            sku_name            = "EP1"
        }

        resource "azurerm_storage_account" "sa_fnpremeastus1706" {
            name                     = "fnpremeastus1706sa"
            resource_group_name      = "rg-demo-terraform"
            location                 = "East US"
            account_tier             = "Standard"
            account_replication_type = "LRS"
        }

        resource "azurerm_windows_function_app" "func_fn-prem-eastus-1706" {
            name                = "fn-prem-eastus-1706"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            service_plan_id     = azurerm_service_plan.asp_fn-prem-eastus-1706.id

            storage_account_name       = azurerm_storage_account.sa_fnpremeastus1706.name
            storage_account_access_key = azurerm_storage_account.sa_fnpremeastus1706.primary_access_key

            site_config {
                application_stack {
                    dotnet_version = "v8.0"
                }
            }

            app_settings = {
                FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
            }
        }
        