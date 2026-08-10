# 📦 Azure Storage Container Module

This Terraform module provisions Blob Storage Containers within target Storage Accounts using key-based mapping.

## 🌟 Features
- 📦 Dynamic Blob Container creation.
- 🔑 Linked to parent Storage Account IDs via `storage_key`.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_storage_container`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_container)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 📦 `storage_container` | `map(object({ name = string, storage_key = string }))` | Map of Blob Container configurations | Yes 🟢 |
| 💾 `storage_id` | `map(string)` | Map of Storage Account IDs from Storage Account module | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 🆔 `container_id` | `map(string)` | Map of Storage Container IDs keyed by container alias |

## 💻 Example Usage

```hcl
module "storage_container" {
  source = "../../modules/azurerm_storage_container"

  storage_container = {
    "cnt1" = {
      name        = "tfstate"
      storage_key = "stg1"
    }
  }

  storage_id = module.storage_account.stg_acc_id
}
```
