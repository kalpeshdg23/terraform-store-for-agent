
                resource "azurerm_storage_account" "sa_lastandard190602" {
                    name                     = "lastandard190602sa"
                    resource_group_name      = "rg-demo-terraform"
                    location                 = "Central India"
                    account_tier             = "Standard"
                    account_replication_type = "LRS"
                }
                resource "azurerm_service_plan" "existing_plan" {
                    name                = "aslatestdemo1906-plan"
                    resource_group_name = "rg-demo-terraform"
                }
                resource "azurerm_logic_app_standard" "logic_la-standard-190602" {
                    name                       = "la-standard-190602"
                    location                   = "Central India"
                    resource_group_name        = "rg-demo-terraform"
                    app_service_plan_id        = data.azurerm_service_plan.existing_plan.id
                    storage_account_name       = azurerm_storage_account.sa_lastandard190602.name
                    storage_account_access_key = azurerm_storage_account.sa_lastandard190602.primary_access_key
                    version = "~4"
                }
            