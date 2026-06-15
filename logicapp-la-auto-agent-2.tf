
            resource "azurerm_storage_account" "sa_laautoagent2" {
                name                     = "laautoagent2sa"
                resource_group_name      = "rg-demo-terraform"
                location                 = "central india"
                account_tier             = "Standard"
                account_replication_type = "LRS"
            }
            resource "azurerm_service_plan" "plan_la-auto-agent-2" {
                name                = "la-auto-agent-2-plan"
                location            = "central india"
                resource_group_name = "rg-demo-terraform"
                os_type  = "Windows"
                sku_name = "WS1"
            }
            resource "azurerm_logic_app_standard" "logic_la-auto-agent-2" {
                name                       = "la-auto-agent-2"
                location                   = "central india"
                resource_group_name        = "rg-demo-terraform"
                app_service_plan_id        = azurerm_service_plan.plan_la-auto-agent-2.id
                storage_account_name       = azurerm_storage_account.sa_laautoagent2.name
                storage_account_access_key = azurerm_storage_account.sa_laautoagent2.primary_access_key
                version = "~4"
            }