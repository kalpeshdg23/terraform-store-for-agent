terraform {
    backend "azurerm" {
        resource_group_name = "rg-tfstate"
        storage_account_name = "kstfstate0012393"
        container_name = "tfstate"
        key = "agent.tfstate"
    }
}