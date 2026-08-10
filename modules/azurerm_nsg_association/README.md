# 🔗 Azure Subnet NSG Association Module

This Terraform module associates Network Security Groups (NSGs) with Subnets using map key lookups.

## 🌟 Features
- 🔗 Decoupled mapping between Subnet keys and NSG keys.
- ⚡ Bulk association management.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_subnet_network_security_group_association`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_network_security_group_association)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🔗 `nsg_association` | `map(object({ subnet_key = string, nsg_key = string }))` | Map defining subnet-to-NSG bindings | Yes 🟢 |
| 🔌 `subnet_id` | `map(string)` | Map of subnet IDs from Subnet module | Yes 🟢 |
| 🛡️ `nsg_id` | `map(string)` | Map of NSG IDs from NSG module | Yes 🟢 |

## 📤 Outputs
*(No outputs exported by this module)*

## 💻 Example Usage

```hcl
module "nsg_association" {
  source = "../../modules/azurerm_nsg_association"

  nsg_association = {
    frontend = {
      subnet_key = "subnet2"
      nsg_key    = "nsg2"
    }
  }

  subnet_id = module.subnet.subnet_id
  nsg_id    = module.nsg.nsg_id
}
```
