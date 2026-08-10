# 🔌 Azure Subnet Module

This Terraform module creates and manages Azure Subnets within specified Virtual Networks and Resource Groups.

## 🌟 Features
- 🔗 Map-driven subnet provisioning linking `vnet_key` and `rg_key`.
- 🌐 Flexible address prefix configuration per subnet.
- 🔑 Keyed output maps for seamless downstream association (NSG, NAT Gateway).

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_subnet`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🔌 `subnet` | `map(object({ name = string, vnet_key = string, rg_key = string, address_prefixes = list(string) }))` | Map of subnet definitions | Yes 🟢 |
| 🌐 `vnet_name` | `map(string)` | Map of Virtual Network names from VNet module | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Optional tags | No ⚪ (Default: `{}`) |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 📛 `subnet_name` | `map(string)` | Map of subnet names keyed by subnet alias |
| 🆔 `subnet_id` | `map(string)` | Map of subnet IDs keyed by subnet alias |

## 💻 Example Usage

```hcl
module "subnet" {
  source = "../../modules/azurerm_subnet"

  subnet = {
    "subnet1" = {
      name             = "FrontendSubnet"
      vnet_key         = "vnet1"
      rg_key           = "rg2"
      address_prefixes = ["10.0.1.0/24"]
    }
  }

  rg_name     = module.resource_group.rg_name
  vnet_name   = module.vnet.vnet_name
  common_tags = local.dev_tags
}
```
