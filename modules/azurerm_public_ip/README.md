# 🌍 Azure Public IP (PIP) Module

This Terraform module provisions static Azure Public IP Addresses mapped to target Resource Groups.

## 🌟 Features
- ⚡ Static IP allocation method by default.
- 🗺️ Linked to Resource Group location and name via `rg_key`.
- 🏷️ Tagging integration.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_public_ip`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🌍 `pip` | `map(object({ name = string, rg_key = string }))` | Map of Public IP configurations | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to Public IPs | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 🆔 `pip_id` | `map(string)` | Map of Public IP IDs keyed by PIP alias |
| 📛 `pip_name` | `map(string)` | Map of Public IP names keyed by PIP alias |

## 💻 Example Usage

```hcl
module "pip" {
  source = "../../modules/azurerm_public_ip"

  pip = {
    "pip1" = {
      name   = "pip-nat-dev-001"
      rg_key = "rg2"
    }
  }

  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}
```
