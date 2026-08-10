# 🚪 Azure NAT Gateway Module

This Terraform module provisions Azure NAT Gateways to provide outbound internet connectivity for private subnets.

## 🌟 Features
- 🚪 Dynamic creation of NAT Gateways via `for_each`.
- 📁 Key-based Resource Group mapping (`rg_key`).
- 🏷️ Standardized resource tagging.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_nat_gateway`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/nat_gateway)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🚪 `nat` | `map(object({ name = string, rg_key = string }))` | Map of NAT Gateway configurations | Yes 🟢 |
| 📁 `rg_name` | `map(string)` | Map of Resource Group names from RG module | Yes 🟢 |
| 📍 `rg_location` | `map(string)` | Map of Resource Group locations from RG module | Yes 🟢 |
| 🏷️ `common_tags` | `map(string)` | Key-value tags to apply to NAT Gateways | Yes 🟢 |

## 📤 Outputs

| Name | Type | Description |
| :--- | :--- | :--- |
| 🆔 `nat_id` | `map(string)` | Map of NAT Gateway IDs keyed by NAT alias |
| 📛 `nat_name` | `map(string)` | Map of NAT Gateway names keyed by NAT alias |

## 💻 Example Usage

```hcl
module "nat" {
  source = "../../modules/azurerm_nat_gateway"

  nat = {
    "nat1" = {
      name   = "nat-dev-001"
      rg_key = "rg2"
    }
  }

  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}
```
