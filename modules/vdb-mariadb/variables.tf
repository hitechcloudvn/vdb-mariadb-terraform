variable "plan" {
  description = "vDB MariaDB plan: starter, standard, performance or enterprise."
  type        = string

  validation {
    condition     = contains(["starter", "standard", "performance", "enterprise"], var.plan)
    error_message = "plan must be one of: starter, standard, performance, enterprise."
  }
}

variable "region" {
  description = "Data center: hn (Hà Nội), hcm-vng (TP. Hồ Chí Minh – VNG) or hcm-ttepz (TP. Hồ Chí Minh – Tân Thuận)."
  type        = string
  default     = "hn"

  validation {
    condition     = contains(["hn", "hcm-vng", "hcm-ttepz"], var.region)
    error_message = "region must be one of: hn, hcm-vng, hcm-ttepz."
  }
}

variable "mariadb_version" {
  description = "MariaDB version on the order form: 11.4 or 10.11. vDB also offers 11.8 LTS, but the order form has no option id for it yet: choose 11.8 in the customer portal or ask support."
  type        = string
  default     = "11.4"

  validation {
    condition     = contains(["11.4", "10.11"], var.mariadb_version)
    error_message = "mariadb_version must be 11.4 or 10.11. For 11.8 LTS order in the customer portal (https://my.hitechcloud.vn) or ask support."
  }
}

variable "ha" {
  description = "High availability: single, primary-replica (automatic failover) or cluster3."
  type        = string
  default     = "single"

  validation {
    condition     = contains(["single", "primary-replica", "cluster3"], var.ha)
    error_message = "ha must be one of: single, primary-replica, cluster3."
  }
}

variable "backup_retention_days" {
  description = "Managed backup retention in days: 7 (included), 14 or 30."
  type        = number
  default     = 7

  validation {
    condition     = contains([7, 14, 30], var.backup_retention_days)
    error_message = "backup_retention_days must be 7, 14 or 30."
  }
}

variable "extra_storage_gb" {
  description = "Additional NVMe storage in GB (0 = none)."
  type        = number
  default     = 0

  validation {
    condition     = var.extra_storage_gb >= 0 && floor(var.extra_storage_gb) == var.extra_storage_gb
    error_message = "extra_storage_gb must be a whole number >= 0."
  }
}

variable "private_network" {
  description = "Attach a private VPC connection (no charge)."
  type        = bool
  default     = false
}

variable "read_replicas" {
  description = "Number of read replicas (0 = none)."
  type        = number
  default     = 0

  validation {
    condition     = var.read_replicas >= 0 && var.read_replicas <= 10 && floor(var.read_replicas) == var.read_replicas
    error_message = "read_replicas must be a whole number between 0 and 10."
  }
}

variable "dba_service" {
  description = "Optional DBA service: none, 4h (monitoring & query tuning 4 h/month) or 12h (dedicated DBA 12 h/month)."
  type        = string
  default     = "none"

  validation {
    condition     = contains(["none", "4h", "12h"], var.dba_service)
    error_message = "dba_service must be one of: none, 4h, 12h."
  }
}

variable "support_level" {
  description = "Support level: standard, priority or enterprise."
  type        = string
  default     = "standard"

  validation {
    condition     = contains(["standard", "priority", "enterprise"], var.support_level)
    error_message = "support_level must be one of: standard, priority, enterprise."
  }
}

variable "allow_ips" {
  description = "IP addresses or CIDR blocks allowed to connect (sent comma-separated). Empty = decide in the portal."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for ip in var.allow_ips :
      can(cidrhost(ip, 0)) || can(cidrhost("${ip}/32", 0)) || can(cidrhost("${ip}/128", 0))
    ])
    error_message = "Each allow_ips entry must be an IPv4/IPv6 address or CIDR block."
  }

  validation {
    condition     = !contains(var.allow_ips, "0.0.0.0/0") && !contains(var.allow_ips, "::/0")
    error_message = "Refusing to open the database to the whole internet (0.0.0.0/0 or ::/0)."
  }
}

variable "db_name" {
  description = "Initial database name (letters, digits, underscore; max 64). null = none."
  type        = string
  default     = null

  validation {
    condition     = var.db_name == null || can(regex("^[A-Za-z0-9_]{1,64}$", var.db_name))
    error_message = "db_name must match ^[A-Za-z0-9_]{1,64}$."
  }
}

variable "cycle" {
  description = "Billing cycle: m (monthly), q, s, a (annually), b or t."
  type        = string
  default     = "m"

  validation {
    condition     = contains(["m", "q", "s", "a", "b", "t"], var.cycle)
    error_message = "cycle must be one of: m, q, s, a, b, t."
  }
}

variable "label" {
  description = "Display label of the service in the customer portal."
  type        = string
  default     = null
}

variable "pay_with_balance" {
  description = "Pay the order invoice from the account balance immediately. Default false: the invoice stays unpaid."
  type        = bool
  default     = false
}

variable "cancel_immediately" {
  description = "On destroy, request immediate termination instead of cancellation at the end of the billing period."
  type        = bool
  default     = false
}
