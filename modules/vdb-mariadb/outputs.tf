output "service_id" {
  description = "Service id in the customer portal."
  value       = hitechcloud_service.this.id
}

output "status" {
  description = "Service status (Pending, Active, ...)."
  value       = hitechcloud_service.this.status
}

output "invoice_id" {
  description = "Invoice issued for the order."
  value       = hitechcloud_service.this.invoice_id
}

output "next_due" {
  description = "Next due date."
  value       = hitechcloud_service.this.next_due
}

output "product_id" {
  description = "Product id that was ordered."
  value       = local.product.product_id
}

output "custom_options" {
  description = "Configurable options sent with the order (option category id => value)."
  value       = local.custom
}

output "plan_spec" {
  description = "Instance class and size of the chosen plan."
  value = {
    plan           = var.plan
    instance_class = local.product.instance_class
    vcpu           = local.product.vcpu
    ram_gb         = local.product.ram_gb
    free_backup_gb = local.product.free_backup_gb
  }
}

output "connection_details" {
  description = "Where to find host, port, user and CA certificate."
  value       = "Open the service in the customer portal (https://my.hitechcloud.vn) to get host, port, credentials and the TLS CA certificate."
}
