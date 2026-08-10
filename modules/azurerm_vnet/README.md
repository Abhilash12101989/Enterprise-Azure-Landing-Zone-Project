# 🌐 Azure Virtual Network (VNet) Module

This Terraform module manages Azure Virtual Networks (VNets) dynamically across resource groups.

## 🌟 Features
- ⚡ Dynamic Virtual Network creation linked to Resource Group maps via `rg_key`.
- 🗺️ Multi-address space support per VNet.
- 🏷️ Standardized common tagging across all VNets.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_virtual_network`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🌐 `virtual_network` | `map(object({ name = string, rg_key = string, address_space = list(string) }))` | Map of Virtual Network configurations | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to Virtual Networks | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 📛 `vnet_name` | `map(string)` | Map of VNet names keyed by VNet alias |
| 🆔 `vnet_id` | `map(string)` | Map of VNet IDs keyed by VNet alias |

## 💻 Example Usage

```hcl
module "vnet" {
  source = "../../modules/azurerm_vnet"

  virtual_network = {
    "vnet1" = {
      name          = "vnet-dev-networking-001"
      rg_key        = "rg2"
      address_space = ["10.0.0.0/16"]
    }
  }

  rg_name     = module.resource_group.rg_name
  rg_location = module.resource_group.rg_location
  common_tags = local.dev_tags
}
```
