# 📁 Azure Resource Group Module

This Terraform module provisions one or more Azure Resource Groups using a map input configuration.

## 🌟 Features
- 🚀 Bulk creation of Resource Groups via `for_each`.
- 🏷️ Common tagging support across all resource groups.
- 🔑 Key-based map mapping for downstream modules.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_resource_group`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🔹 `resource_group` | `map(object({ name = string, location = string }))` | Map of Resource Group configurations keyed by RG alias | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to all Resource Groups | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 🏷️ `rg_name` | `map(string)` | Map of Resource Group names keyed by RG alias |
| 🆔 `rg_id` | `map(string)` | Map of Resource Group IDs keyed by RG alias |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations keyed by RG alias |

## 💻 Example Usage

```hcl
module "resource_group" {
  source = "../../modules/azurerm_resource_group"

  resource_group = {
    "rg2" = {
      name     = "rg-dev-networking-001"
      location = "centralindia"
    }
  }

  common_tags = {
    Environment = "Dev"
    Project     = "Enterprise Azure Landing Zone"
  }
}
```
