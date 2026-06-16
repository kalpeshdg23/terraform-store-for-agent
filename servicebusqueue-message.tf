
            resource "azurerm_servicebus_queue" "queue_tempqueue" {
            name         = "tempqueue"
            namespace_id = azurerm_servicebus_namespace.sb_message.id
            }
            