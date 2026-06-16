
            resource "azurerm_servicebus_namespace" "sb_sb-central-india-160624" {
            name                = "sb-central-india-160624"
            location            = "central india"
            resource_group_name = "rg-demo-terraform"
            sku                 = "Standard"
            }
            