# Production-style vDB MariaDB: Standard plan, primary + replica with automatic failover,
# 30-day backups, private VPC, two read replicas, extra NVMe storage.
module "db" {
  source = "../../modules/vdb-mariadb"

  plan                  = "standard"
  region                = "hcm-vng"
  mariadb_version       = "11.4"
  ha                    = "primary-replica"
  backup_retention_days = 30
  extra_storage_gb      = 200
  private_network       = true
  read_replicas         = 2
  support_level         = "priority"
  allow_ips             = ["198.51.100.0/28"] # your application subnet
  db_name               = "shop"
  cycle                 = "a"
  label                 = "shop-prod-db"

  # Leave the invoice unpaid until you review it in the customer portal.
  pay_with_balance = false
}

output "service_id" {
  value = module.db.service_id
}

output "plan_spec" {
  value = module.db.plan_spec
}

output "connection_details" {
  value = module.db.connection_details
}
