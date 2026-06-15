
            resource "azurerm_storage_account" "sa_orderworkflow" {
                name                     = "orderworkflowsa"
                resource_group_name      = "rg-demo-terraform"
                location                 = "East US"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }
            resource "azurerm_service_plan" "plan_order-workflow" {
                name                = "order-workflow-plan"
                location            = "East US"
                resource_group_name = "rg-demo-terraform"
                os_type  = "Windows"
                sku_name = "WS1"
            }
            resource "azurerm_logic_app_standard" "logic_order-workflow" {
                name                       = "order-workflow"
                location                   = "East US"
                resource_group_name        = "rg-demo-terraform"
                app_service_plan_id        = azurerm_service_plan.plan_order-workflow.id
                storage_account_name       = azurerm_storage_account.sa_orderworkflow.name
                storage_account_access_key = azurerm_storage_account.sa_orderworkflow.primary_access_key
                version = "~4"
            }