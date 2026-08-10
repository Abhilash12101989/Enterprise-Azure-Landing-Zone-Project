locals {
  tags = {

    common_tags = {
      Environment = "Dev"
      Project     = "Enterprise Azure Landing Zone"
      ManagedBy   = "Terraform"
      Owner       = "Cloud Platform Team"
      CostCenter  = "IT"
      Department  = "Cloud"
      Criticality = "Non-Production"
      IaC         = "Terraform"
    }
  }
}

