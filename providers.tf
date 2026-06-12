terraform {
    required_version = ">=1.5"

    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~>4.0"
        }
    }
}

provider "azurerm" {
    features {}
    subscription_id = "434ff663-c433-4be9-b549-7fb214223e6a"
}