# 💾 Azure Storage Account Module

This Terraform module provisions enterprise-grade Azure Storage Accounts with security best practices defaults.

## 🌟 Features
- 🔒 Enforces TLS 1.2 minimum version by default.
- 🛡️ HTTPS-only traffic enabled by default.
- 🚫 Restricts public access to nested items by default.
- 🗺️ Keyed Resource Group mapping (`rg_key`).

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_storage_account`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 💾 `storage_account` | `map(object({...}))` | Map of Storage Account definitions and security settings | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to Storage Accounts | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 📛 `stg_acc_name` | `map(string)` | Map of Storage Account names keyed by alias |
| 🆔 `stg_acc_id` | `map(string)` | Map of Storage Account IDs keyed by alias |

## 💻 Example Usage

```hcl
module "storage_account" {
  source = "../../modules/azurerm_storage_account"

  storage_account = {
    "stg1" = {
      name                     = "stgmgmtdev001"
      rg_key                   = "rg5"
      account_tier             = "Standard"
      account_replication_type = "LRS"
    }
  }

  rg_name     = module.resource_group.rg_name
  rg_location = module.resource_group.rg_location
  common_tags = local.dev_tags
}
```
