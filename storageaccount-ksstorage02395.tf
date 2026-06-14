
            resource "azurerm_storage_account" "ksstorage02395" {
                name = "ksstorage02395"
                resource_group_name = "rg-demo-terraform"
                location = "centralindia"
                account_tier = "Standard"
                account_replication_type = "LRS"
            }
        