
            resource "azurerm_storage_account" "sa_la_auto_agent_1" {
                name                     = "la_auto_agent_1sa"
                resource_group_name      = "rg-demo-terraform"
                location                 = "central india"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }
            resource "azurerm_service_plan" "plan_la_auto_agent_1" {
                name                = "la-auto-agent-1-plan"
                location            = "central india"
                resource_group_name = "rg-demo-terraform"
                os_type  = "Windows"
                sku_name = "WS1"
            }
            resource "azurerm_logic_app_standard" "logic_la_auto_agent_1" {
                name                       = "la-auto-agent-1"
                location                   = "central india"
                resource_group_name        = "rg-demo-terraform"
                app_service_plan_id        = azurerm_service_plan.plan_la_auto_agent_1.id
                storage_account_name       = azurerm_storage_account.sa_la_auto_agent_1.name
                storage_account_access_key = azurerm_storage_account.sa_la_auto_agent_1.primary_access_key
                version = "~4"
            }