
            data "azurerm_service_plan" "existing_plan" {
                name                = "as-demo-agentic-ai-1606-plan"
                resource_group_name = "rg-demo-terraform"            
            }

            resource "azurerm_storage_account" "sa_asdemoagenticai1606plan" {
                name                     = "asdemoagenticai1606plansa"
                resource_group_name      = "rg-demo-terraform"
                location                 = "East US"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }

            resource "azurerm_windows_function_app" "func_as-demo-agentic-ai-1606-plan" {
                name                = "as-demo-agentic-ai-1606-plan"
                location            = "East US"
                resource_group_name = "rg-demo-terraform"
                service_plan_id     = data.azurerm_service_plan.existing_plan.id

                storage_account_name       = azurerm_storage_account.sa_asdemoagenticai1606plan.name
                storage_account_access_key = azurerm_storage_account.sa_asdemoagenticai1606plan.primary_access_key

                site_config {
                    application_stack {
                        dotnet_version = "v8.0"
                    }
                }

                app_settings = {
                    FUNCTIONS_WORKER_RUNTIME = "dotnet-isolated"
                }
            }
            