# Unit tests for the plan/option mapping. No API calls: the provider is mocked.
mock_provider "hitechcloud" {
  mock_resource "hitechcloud_service" {
    defaults = {
      id     = "100001"
      status = "Pending"
    }
  }
}

run "starter_defaults" {
  command = plan

  variables {
    plan = "starter"
  }

  assert {
    condition     = hitechcloud_service.this.product_id == "3581"
    error_message = "starter must map to product 3581"
  }

  assert {
    condition = hitechcloud_service.this.custom == tomap({
      "5948" = "28577" # region hn
      "5949" = "28579" # 11.4
      "5950" = "28581" # single
      "5951" = "28584" # 7 days
      "5953" = "28588" # no private network
      "7791" = "34242" # no DBA
      "7792" = "34245" # standard support
    })
    error_message = "unexpected default custom options for starter"
  }

  assert {
    condition     = hitechcloud_service.this.cycle == "m" && hitechcloud_service.this.pay_with_balance == false
    error_message = "defaults must be monthly and not pay from balance"
  }
}

run "standard_ha_hcm" {
  command = plan

  variables {
    plan                  = "standard"
    region                = "hcm-vng"
    mariadb_version       = "10.11"
    ha                    = "primary-replica"
    backup_retention_days = 14
    extra_storage_gb      = 200
    private_network       = true
    read_replicas         = 2
    allow_ips             = ["203.0.113.10", "198.51.100.0/24"]
    db_name               = "app"
    cycle                 = "a"
    label                 = "prod-db"
  }

  assert {
    condition     = hitechcloud_service.this.product_id == "3582"
    error_message = "standard must map to product 3582"
  }

  assert {
    condition = hitechcloud_service.this.custom == tomap({
      "5954"  = "28591"
      "5955"  = "28593"
      "5956"  = "28595"
      "5957"  = "28598"
      "5958"  = "200"
      "5959"  = "28602"
      "7793"  = "2"
      "7794"  = "34249"
      "7795"  = "34252"
      "11456" = "203.0.113.10,198.51.100.0/24"
      "11457" = "app"
    })
    error_message = "unexpected custom options for standard HA"
  }

  assert {
    condition     = output.plan_spec.vcpu == 4 && output.plan_spec.ram_gb == 16
    error_message = "standard is 4 vCPU / 16 GB"
  }
}

run "performance_cluster" {
  command = plan

  variables {
    plan                  = "performance"
    region                = "hcm-ttepz"
    ha                    = "cluster3"
    backup_retention_days = 30
    dba_service           = "4h"
    support_level         = "priority"
  }

  assert {
    condition     = hitechcloud_service.this.product_id == "3583"
    error_message = "performance must map to product 3583"
  }

  assert {
    condition = (
      hitechcloud_service.this.custom["5960"] == "29222" &&
      hitechcloud_service.this.custom["5961"] == "28605" &&
      hitechcloud_service.this.custom["5962"] == "28609" &&
      hitechcloud_service.this.custom["5963"] == "28612" &&
      hitechcloud_service.this.custom["7797"] == "34257" &&
      hitechcloud_service.this.custom["7798"] == "34260"
    )
    error_message = "unexpected custom options for performance cluster"
  }
}

run "enterprise_full" {
  command = plan

  variables {
    plan            = "enterprise"
    mariadb_version = "10.11"
    dba_service     = "12h"
    support_level   = "enterprise"
    private_network = true
  }

  assert {
    condition     = hitechcloud_service.this.product_id == "3584"
    error_message = "enterprise must map to product 3584"
  }

  assert {
    condition = (
      hitechcloud_service.this.custom["5966"] == "28616" &&
      hitechcloud_service.this.custom["5967"] == "28619" &&
      hitechcloud_service.this.custom["5971"] == "28628" &&
      hitechcloud_service.this.custom["7800"] == "34265" &&
      hitechcloud_service.this.custom["7801"] == "34268" &&
      length(hitechcloud_service.this.custom) == 7
    )
    error_message = "unexpected custom options for enterprise"
  }
}

run "apply_with_mock" {
  variables {
    plan = "starter"
  }

  assert {
    condition     = output.service_id == "100001" && output.status == "Pending"
    error_message = "outputs must come from the service resource"
  }
}

run "rejects_unknown_plan" {
  command = plan

  variables {
    plan = "huge"
  }

  expect_failures = [var.plan]
}

run "version_11_8_every_plan" {
  command = plan

  variables {
    plan            = "enterprise"
    mariadb_version = "11.8"
  }

  assert {
    condition     = hitechcloud_service.this.custom["5967"] == "41350"
    error_message = "enterprise 11.8 must map to option 41350 in category 5967"
  }

  assert {
    condition = (
      local.catalog.starter.options.version.items["11.8"] == "41347" &&
      local.catalog.standard.options.version.items["11.8"] == "41348" &&
      local.catalog.performance.options.version.items["11.8"] == "41349" &&
      local.catalog.enterprise.options.version.items["11.8"] == "41350"
    )
    error_message = "11.8 option ids per plan are wrong"
  }
}

run "rejects_unknown_version" {
  command = plan

  variables {
    plan            = "starter"
    mariadb_version = "10.6"
  }

  expect_failures = [var.mariadb_version]
}

run "rejects_open_internet" {
  command = plan

  variables {
    plan      = "starter"
    allow_ips = ["0.0.0.0/0"]
  }

  expect_failures = [var.allow_ips]
}

run "rejects_bad_ip_and_retention" {
  command = plan

  variables {
    plan                  = "starter"
    allow_ips             = ["not-an-ip"]
    backup_retention_days = 10
  }

  expect_failures = [var.allow_ips, var.backup_retention_days]
}
