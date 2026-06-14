
            resource "azurerm_storage_account" "ksstorage02397" {
                name = "ksstorage02397"
                resource_group_name = "rg-demo-terraform"
                location = "Central India"
                account_tier = "Standard"
                account_replication_type = "LRS"
            }
        