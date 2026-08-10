# 🔀 Azure Subnet NAT Gateway Association Module

This Terraform module associates Subnets with Azure NAT Gateways to route outbound internet traffic.

## 🌟 Features
- 🔀 Flexible map-based Subnet to NAT Gateway binding.
- ⚡ Multiple subnet association support.

## 🏗️ Resources Provisioned
- 🔹 [`azurerm_subnet_nat_gateway_association`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_nat_gateway_association)

## 📋 Inputs

| Name | Type | Description | Required |
| :--- | :--- | :--- | :---: |
| 🔀 `subnet_nat_assoc` | `map(object({ subnet_key = string, nat_key = string }))` | Map defining Subnet to NAT Gateway bindings | Yes 🟢 |
| 🔌 `subnet_id` | `map(string)` | Map of subnet IDs from Subnet module | Yes 🟢 |
| 🚪 `nat_id` | `map(string)` | Map of NAT Gateway IDs from NAT module | Yes 🟢 |

## 📤 Outputs
*(No outputs exported by this module)*

## 💻 Example Usage

```hcl
module "subnet_nat_assoc" {
  source = "../../modules/azurerm_subnet_nat_gateway_association"

  subnet_nat_assoc = {
    backend_nat = {
      subnet_key = "subnet3"
      nat_key    = "nat1"
    }
  }

  subnet_id = module.subnet.subnet_id
  nat_id    = module.nat.nat_id
}
```
