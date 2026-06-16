
            resource "azurerm_service_plan" "plan_as-demo-agentic-ai-1606" {
            name                = "as-demo-agentic-ai-1606-plan"
            location            = "east us"
            resource_group_name = "rg-demo-terraform"
            os_type             = "Windows"
            sku_name            = "B1"
            }

            resource "azurerm_windows_web_app" "webapp_as-demo-agentic-ai-1606" {
            name                = "as-demo-agentic-ai-1606"
            location            = "east us"
            resource_group_name = "rg-demo-terraform"
            service_plan_id     = azurerm_service_plan.plan_as-demo-agentic-ai-1606.id

            site_config {
                always_on = true
            }
            }
        