terraform {
  required_version = ">= 1.7.0"

  required_providers {
    hitechcloud = {
      source  = "hitechcloudvn/hitechcloud"
      version = "~> 1.3"
    }
  }
}

# Token: export HITECHCLOUD_TOKEN="hbuat_..." (customer portal -> API & MCP).
#
# !!! BILLING WARNING !!!
# ote = true (default here) uses the OTE sandbox: orders are simulated, nothing is billed.
# Setting ote = false places a REAL, billable order on your account.
provider "hitechcloud" {
  ote = var.ote
}

variable "ote" {
  description = "Use the OTE sandbox (simulated, not billed). Set to false only when you really want to order."
  type        = bool
  default     = true
}
