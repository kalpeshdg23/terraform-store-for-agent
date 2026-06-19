
            data "azurerm_service_plan" "existing_plan" {
                name                = "aslatestdemo1906-plan"
                resource_group_name = "rg-demo-terraform"            
            }

            resource "azurerm_storage_account" "sa_fndemo19061" {
                name                     = "fndemo19061sa"
                resource_group_name      = "rg-demo-terraform"
                location                 = ""
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }

            resource "azurerm_windows_function_app" "func_fn-demo-1906-1" {
                name                = "fn-demo-1906-1"
                location            = ""
                resource_group_name = "rg-demo-terraform"
                service_plan_id     = data.azurerm_service_plan.existing_plan.id

                storage_account_name       = azurerm_storage_account.sa_fndemo19061.name
                storage_account_access_key = azurerm_storage_account.sa_fndemo19061.primary_access_key

                site_config {
                    application_stack {
                        dotnet_version = "v8.0"
                    }
                }

                app_settings = {
                    FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
                }
            }
            