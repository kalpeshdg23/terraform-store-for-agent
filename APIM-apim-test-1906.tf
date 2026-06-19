
            resource "azurerm_api_management" "apim" {
                name                = "apim-test-1906"
                location            = "Central India"
                resource_group_name = "rg-demo-terraform"
                publisher_name      = "Kalpesh"
                publisher_email     = "kalpdg23@outlook.com"
                sku_name            = "Developer_1"
                identity {
                    type = "SystemAssigned"
                }
            }
        