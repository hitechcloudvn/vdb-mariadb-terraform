terraform {
  required_version = ">= 1.7.0"

  required_providers {
    hitechcloud = {
      # Not on registry.terraform.io: install from the GitHub release into a
      # filesystem mirror (see scripts/install-provider.sh).
      source  = "hitechcloudvn/hitechcloud"
      version = "~> 1.3"
    }
  }
}
