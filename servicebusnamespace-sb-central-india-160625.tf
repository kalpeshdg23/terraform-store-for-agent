
            resource "azurerm_servicebus_namespace" "sb_sb-central-india-160625" {
            name                = "sb-central-india-160625"
            location            = "central india"
            resource_group_name = "rg-demo-terraform"
            sku                 = "Standard"
            }
            