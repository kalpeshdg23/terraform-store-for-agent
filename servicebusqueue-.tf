
            data "azurerm_servicebus_namespace" "existing_sb-kpmg-demo-terraform" {
                name = "sb-kpmg-demo-terraform"
                resource_group_name = "rg-demo-terraform"
            }
            resource "azurerm_servicebus_queue" "queue_orders" {
                name         = "orders"
                namespace_id = data.azurerm_servicebus_namespace.existing_sb-kpmg-demo-terraform.id
            }
            