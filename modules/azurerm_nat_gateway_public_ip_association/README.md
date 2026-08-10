# 📌 Azure NAT Gateway Public IP Association Module

This Terraform module associates Public IP addresses with Azure NAT Gateways.

## 🌟 Features
- 📌 Dynamic binding between NAT Gateway keys and Public IP keys.
- ⚡ Multiple PIP to NAT Gateway association support.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_nat_gateway_public_ip_association`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/nat_gateway_public_ip_association)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 📌 `pip_nat_assoc` | `map(object({ nat_key = string, pip_key = string }))` | Map defining NAT Gateway to Public IP bindings | Yes 🟢 |
| 🚪 `nat_id` | `map(string)` | Map of NAT Gateway IDs from NAT module | Yes 🟢 |
| 🌍 `pip_id` | `map(string)` | Map of Public IP IDs from Public IP module | Yes 🟢 |

## 📤 Outputs
*(No outputs exported by this module)*

## 💻 Example Usage

```hcl
module "pip_nat_assoc" {
  source = "../../modules/azurerm_nat_gateway_public_ip_association"

  pip_nat_assoc = {
    nat_pip_1 = {
      nat_key = "nat1"
      pip_key = "pip1"
    }
  }

  nat_id = module.nat.nat_id
  pip_id = module.pip.pip_id
}
```
