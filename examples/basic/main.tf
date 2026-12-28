# Smallest useful vDB MariaDB: Starter plan, Hà Nội, MariaDB 11.4, single node.
module "db" {
  source = "../../modules/vdb-mariadb"

  plan      = "starter"
  region    = "hn"
  db_name   = "app"
  allow_ips = ["203.0.113.10"] # replace with your application's public IP
  label     = "dev-db"
}

output "service_id" {
  value = module.db.service_id
}

output "custom_options" {
  value = module.db.custom_options
}
