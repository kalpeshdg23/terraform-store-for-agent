
        data "azurerm_client_config" "current_kv-demo-pdp-2206" {}

        resource "azurerm_key_vault" "kv_kv-demo-pdp-2206" {
            name                = "kv-demo-pdp-2206"
            location            = "Central India"
            resource_group_name = "rg-pdp"
            tenant_id           = data.azurerm_client_config.current_kv-demo-pdp-2206.tenant_id
            sku_name            = "standard"
        }
        