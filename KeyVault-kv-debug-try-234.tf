
        data "azurerm_client_config" "current_kv-debug-try-234" {}

        resource "azurerm_key_vault" "kv_kv-debug-try-234" {
            name                = "kv-debug-try-234"
            location            = "East US"
            resource_group_name = "rg-demo-terraform"
            tenant_id           = data.azurerm_client_config.current_kv-debug-try-234.tenant_id
            sku_name            = "standard"
        }
        