
            data "azurerm_servicbus_namespace" "existing_sb-central-india-160625" {
                name = "sb-central-india-160625"
                resource_group_name = "rg-demo-terraform"
            }
            resource "azurerm_servicebus_queue" "queue_" {
                name         = ""
                namespace_id = azurerm_servicebus_namespace.existing_sb-central-india-160625.id
            }
            