
        data "azurerm_client_config" "current_my-keyvault-unique2206" {}

        resource "azurerm_key_vault" "kv_my-keyvault-unique2206" {
            name                = "my-keyvault-unique2206"
            location            = "Central India"
            resource_group_name = "rg-pdp"
            tenant_id           = data.azurerm_client_config.current_my-keyvault-unique2206.tenant_id
            sku_name            = "standard"
        }
        