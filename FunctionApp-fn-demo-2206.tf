
            resource "azurerm_service_plan" "asp_fn-demo-2206" {
                name                = "fn-demo-2206-plan"
                location            = "East US"
                resource_group_name = "rg-demo-terraform"
                os_type             = "Windows"
                sku_name            = "Y1"
            }
            
            resource "azurerm_storage_account" "sa_fndemo2206" {
                name                     = "fndemo2206sa"
                resource_group_name      = "rg-demo-terraform"
                location                 = "East US"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }

            resource "azurerm_windows_function_app" "func_fn-demo-2206" {
                name                = "fn-demo-2206"
                location            = "East US"
                resource_group_name = "rg-demo-terraform"
                service_plan_id     = azurerm_service_plan.asp_fn-demo-2206.id

                storage_account_name       = azurerm_storage_account.sa_fndemo2206.name
                storage_account_access_key = azurerm_storage_account.sa_fndemo2206.primary_access_key

                site_config {
                    application_stack {
                        dotnet_version = "v8.0"
                    }
                }

                app_settings = {
                    FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
                }
            }
            