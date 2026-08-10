# 🛡️ Azure Network Security Group (NSG) Module

This Terraform module provisions Azure Network Security Groups (NSGs) and automatically configures mandatory compliance security rules (such as Azure Bastion rules).

## 🌟 Features
- 🛡️ Dynamic creation of Network Security Groups.
- 🔐 Auto-injection of compliant inbound/outbound rules for `AzureBastionSubnet` NSGs (`nsg-bastion`).
- 🏷️ Common tagging across all security groups.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_network_security_group`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_security_group)
- 🔹 [`azurerm_network_security_rule`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_security_rule)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🛡️ `nsg` | `map(object({ name = string, rg_key = string }))` | Map of NSG definitions | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to NSGs | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 🆔 `nsg_id` | `map(string)` | Map of NSG IDs keyed by NSG alias |

## 💻 Example Usage

```hcl
module "nsg" {
  source = "../../modules/azurerm_nsg"

  nsg = {
    "nsg1" = {
      name   = "nsg-frontend"
      rg_key = "rg2"
    }
    "nsg5" = {
      name   = "nsg-bastion"
      rg_key = "rg2"
    }
  }

  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}
```
