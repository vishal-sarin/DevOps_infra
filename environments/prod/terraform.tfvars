project_name  = "myapp"
environment   = "prod"
unique_suffix = "001"
location      = "centralindia"

resource_groups = {
  network = {
    name_suffix = "network"
    tags        = { Purpose = "Networking" }
  }
  compute = {
    name_suffix = "compute"
    tags        = { Purpose = "Compute" }
  }
  shared = {
    name_suffix = "shared"
    tags        = { Purpose = "SecurityAndMonitoring" }
  }
}

vnet_cidr = "10.30.0.0/16"
subnet_cidrs = {
  frontend = "10.30.1.0/24"
  backend  = "10.30.2.0/24"
  database = "10.30.3.0/24"
  firewall = "10.30.250.0/26"
}

backend_port               = 8080
database_port              = 5432
enable_azure_firewall      = true
key_vault_purge_protection = true
storage_replication_type   = "ZRS"
log_retention_days         = 90

vms = {
  frontend = {
    vm_size          = "Standard_D2as_v4"
    create_public_ip = true
    os_disk_type     = "Premium_LRS"
    os_disk_size_gb  = 32
  }
  backend = {
    vm_size          = "Standard_D2as_v4"
    create_public_ip = false
    os_disk_type     = "Premium_LRS"
    os_disk_size_gb  = 32
  }
  database = {
    vm_size           = "Standard_D2as_v4"
    create_public_ip  = false
    os_disk_type      = "Premium_LRS"
    os_disk_size_gb   = 32
    data_disk_size_gb = 32
    data_disk_type    = "Premium_LRS"
  }
}

extra_tags = {
  CostCenter  = "Production"
  Criticality = "High"
}
