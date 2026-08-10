resource_group = {
  "rg1" = {
    name     = "rg-tfstate-001"
    location = "centralindia"
  }
}

storage_account = {
  "storage_acc" = {
    name                     = "sttfstateajdyvasj001"
    rg_key                   = "rg1"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

storage_container = {
  "c1" = {
    name        = "dev-state"
    storage_key = "storage_acc"
  }
  "c2" = {
    name        = "prod-state"
    storage_key = "storage_acc"
  }
  "c3" = {
    name        = "qa-state"
    storage_key = "storage_acc"
  }
  "c4" = {
    name        = "bootstrap-state"
    storage_key = "storage_acc"
  }
}

