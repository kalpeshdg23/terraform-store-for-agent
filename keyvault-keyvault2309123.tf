
        data "azurerm_client_config" "current" {}

        resource "azurerm_key_vault" "kv" {
            name                = "keyvault2309123"
            location            = "Central India"
            resource_group_name = "rg-demo-terraform"
            tenant_id           = data.azurerm_client_config.current.tenant_id
            sku_name            = "standard"
        }
        