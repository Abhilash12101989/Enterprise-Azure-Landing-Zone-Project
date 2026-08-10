# 01 - Bootstrap Phase Documentation

## Overview
The **Bootstrap Phase** initializes the core Azure Landing Zone infrastructure prerequisites:
- Resource Group for Terraform remote state.
- Azure Storage Account with Blob Container (`tfstate`) to securely store Terraform state files.

## Architecture & Resources
- **Resource Group**: `rg-tfstate-001` (Location: `centralindia`)
- **Storage Account**: `sttfstateajdyvasj001` (Standard LRS, TLS 1.2 min)
- **Blob Container**: `tfstate` (Private access)

## Usage
Navigate to the `Bootstrap/` directory:
```bash
cd Bootstrap
terraform init
terraform plan
terraform apply
```
