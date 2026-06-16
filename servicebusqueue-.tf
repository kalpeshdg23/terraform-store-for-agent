
            data "azurerm_servicbus_namespace" "existing_sb-kpmg-demo-terraform" {
                name = "sb-kpmg-demo-terraform"
                resource_group_name = ""
            }
            resource "azurerm_servicebus_queue" "queue_orders" {
                name         = "orders"
                namespace_id = azurerm_servicebus_namespace.existing_sb-kpmg-demo-terraform.id
            }
            