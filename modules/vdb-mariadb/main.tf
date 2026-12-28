locals {
  product = local.catalog[var.plan]
  opt     = local.product.options

  # Select options: category id => item id of the chosen value.
  selects = {
    (local.opt.region.category)          = local.opt.region.items[var.region]
    (local.opt.version.category)         = local.opt.version.items[var.mariadb_version]
    (local.opt.ha.category)              = local.opt.ha.items[var.ha]
    (local.opt.backup.category)          = local.opt.backup.items[tostring(var.backup_retention_days)]
    (local.opt.private_network.category) = local.opt.private_network.items[var.private_network ? "vpc" : "none"]
    (local.opt.dba.category)             = local.opt.dba.items[var.dba_service]
    (local.opt.support.category)         = local.opt.support.items[var.support_level]
  }

  # Quantity and text options: category id => value, only when set.
  values = merge(
    var.extra_storage_gb > 0 ? { (local.opt.extra_storage.category) = tostring(var.extra_storage_gb) } : {},
    var.read_replicas > 0 ? { (local.opt.read_replica.category) = tostring(var.read_replicas) } : {},
    length(var.allow_ips) > 0 ? { (local.opt.allow_ips.category) = join(",", var.allow_ips) } : {},
    var.db_name != null ? { (local.opt.db_name.category) = var.db_name } : {},
  )

  custom = merge(local.selects, local.values)
}

# WARNING: on production this places a REAL, billable order. Use `ote = true` in the
# provider block to try it in the OTE sandbox first (simulated, nothing billed).
# Destroy sends a cancellation request; it does not delete data instantly or refund.
resource "hitechcloud_service" "this" {
  product_id         = local.product.product_id
  cycle              = var.cycle
  custom             = local.custom
  label              = var.label
  pay_with_balance   = var.pay_with_balance
  cancel_immediately = var.cancel_immediately
}
