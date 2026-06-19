
                resource "azurerm_service_plan" "plan_aslatestdemo1906" {
                    name                = "aslatestdemo1906-plan"
                    location            = "Central India"
                    resource_group_name = "rg-demo-terraform"
                    os_type             = "Windows"
                    sku_name            = "B1"
                }

                resource "azurerm_windows_web_app" "webapp_aslatestdemo1906" {
                    name                = "aslatestdemo1906"
                    location            = "Central India"
                    resource_group_name = "rg-demo-terraform"
                    service_plan_id     = azurerm_service_plan.plan_aslatestdemo1906.id

                    site_config {
                        always_on = true
                    }
                }
            