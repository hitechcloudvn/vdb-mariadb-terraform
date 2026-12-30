<p align="center"><img src="docs/presentation/images/banner-en.png" alt="Terraform module for vDB MariaDB: Order and manage a vDB MariaDB service with named variables instead of raw option ids"></p>

# Terraform module for vDB MariaDB

**English** · [Tiếng Việt](README.vi.md)

A Terraform module for teams who keep their infrastructure in code and use HiTechCloud vDB MariaDB. You write `plan = "standard"` or `ha = "primary-replica"`, and the module sends the right product and option ids through the [HiTechCloud provider](https://github.com/hitechcloudvn/terraform-provider-hitechcloud). **With `ote = false` it places a real, billable order.** Both examples use the OTE sandbox by default, where orders are simulated.

> Independent project by HiTechCloud. Not an official product of, and not endorsed by, the MariaDB Foundation or MariaDB plc. MariaDB is a trademark of MariaDB plc / MariaDB Foundation.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/vdb-mariadb-terraform-en.pptx), [PDF](docs/presentation/vdb-mariadb-terraform-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What you can set: Checked variables; Four plans; Sandbox first; HA, backup, replicas; Private access; Useful outputs"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Write variables → terraform plan → terraform apply → Service created → Connect"></p>

## Billing

> [!WARNING]
> **Billing.** With the production API this module places a **real, billable order**.
> Both examples default to `ote = true` (OTE sandbox: every write is simulated, nothing
> is billed). Set `ote = false` only when you mean to order. `terraform destroy` sends a
> **cancellation request**; it does not refund paid periods. Prices: see the
> [product page](https://hitechcloud.vn/en/vdb-mariadb/).

## Quick start

1. Install the provider (it is **not** on registry.terraform.io) from its GitHub release
   into the local filesystem mirror. The script verifies the SHA256 checksum:

   ```sh
   git clone https://github.com/hitechcloudvn/vdb-mariadb-terraform && cd vdb-mariadb-terraform
   scripts/install-provider.sh 1.3.1
   ```

2. Create a personal access token in the customer portal https://my.hitechcloud.vn →
   **API & MCP**, then:

   ```sh
   export HITECHCLOUD_TOKEN='hbuat_...'
   cd examples/basic
   terraform init
   terraform plan          # OTE sandbox by default
   terraform apply         # simulated order in OTE
   ```

## Usage

```hcl
module "db" {
  source = "github.com/hitechcloudvn/vdb-mariadb-terraform//modules/vdb-mariadb?ref=v0.1.0"

  plan                  = "standard"        # starter | standard | performance | enterprise
  region                = "hcm-vng"         # hn | hcm-vng | hcm-ttepz
  mariadb_version       = "11.4"            # 11.4 | 11.8 | 10.11
  ha                    = "primary-replica" # single | primary-replica | cluster3
  backup_retention_days = 30                # 7 | 14 | 30
  extra_storage_gb      = 200
  private_network       = true
  read_replicas         = 2
  allow_ips             = ["198.51.100.0/28"]
  db_name               = "shop"
  cycle                 = "a"               # m | q | s | a | b | t
  label                 = "shop-prod-db"
}
```

### MariaDB 11.8 LTS

vDB MariaDB offers 11.8 LTS, 11.4 LTS and 10.11 LTS; MariaDB Vector needs 11.8. 11.8 LTS
is selectable in the order form and API: set `mariadb_version = "11.8"` (option ids in
[`catalog.tf`](modules/vdb-mariadb/catalog.tf)).

## Inputs

| Name | Type | Default | Values |
|---|---|---|---|
| `plan` | string | — | `starter`, `standard`, `performance`, `enterprise` |
| `region` | string | `hn` | `hn` (Hà Nội), `hcm-vng` (TP. HCM – VNG), `hcm-ttepz` (TP. HCM – Tân Thuận) |
| `mariadb_version` | string | `11.4` | `11.4`, `11.8`, `10.11` |
| `ha` | string | `single` | `single`, `primary-replica`, `cluster3` |
| `backup_retention_days` | number | `7` | `7` (included), `14`, `30` |
| `extra_storage_gb` | number | `0` | extra NVMe GB |
| `private_network` | bool | `false` | private VPC connection (no charge) |
| `read_replicas` | number | `0` | 0–10 |
| `dba_service` | string | `none` | `none`, `4h`, `12h` (per month) |
| `support_level` | string | `standard` | `standard`, `priority`, `enterprise` |
| `allow_ips` | list(string) | `[]` | IPs/CIDRs; `0.0.0.0/0` and `::/0` are rejected |
| `db_name` | string | `null` | `^[A-Za-z0-9_]{1,64}$` |
| `cycle` | string | `m` | `m`, `q`, `s`, `a`, `b`, `t` |
| `label` | string | `null` | portal label |
| `pay_with_balance` | bool | `false` | pay the invoice from account balance |
| `cancel_immediately` | bool | `false` | on destroy, terminate now instead of end of period |

## Outputs

`service_id`, `status`, `invoice_id`, `next_due`, `product_id`, `custom_options`
(option category id → value sent with the order), `plan_spec` (instance class, vCPU, RAM,
free backup GB), `connection_details` (host, port, credentials and CA come from the portal).

## Plans

| Plan | product_id | Instance class | vCPU | RAM | Free backup |
|---|---|---|---|---|---|
| starter | 3581 | db.ins.s-general-1x2 | 1 | 2 GB | 5 GB |
| standard | 3582 | db.ins.s1-standard-4x16 | 4 | 16 GB | 100 GB |
| performance | 3583 | db.ins.s1-standard-8x32 | 8 | 32 GB | 100 GB |
| enterprise | 3584 | db.ins.s1-highmem-16x128 | 16 | 128 GB | 150 GB |

The option ids live in [`modules/vdb-mariadb/catalog.tf`](modules/vdb-mariadb/catalog.tf).
Verify them against your account at any time:

```hcl
data "hitechcloud_product_config" "vdb" {
  product_id = "3582"
}
output "order_form" { value = data.hitechcloud_product_config.vdb.config }
```

Select options are sent as their item id; quantities (`extra_storage_gb`,
`read_replicas`) as numbers; `allow_ips` comma-separated; `db_name` as text. Check the
result with an OTE order before going to production.

## Tests

[![CI](https://github.com/hitechcloudvn/vdb-mariadb-terraform/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/vdb-mariadb-terraform/actions/workflows/ci.yml)

`terraform test` runs against a **mocked provider** (`mock_provider "hitechcloud"`) and
asserts the product id and the full `custom` map for several combinations, plus the
validation rules. No API calls, no credentials.

```sh
scripts/install-provider.sh 1.3.1
cd modules/vdb-mariadb && terraform init -backend=false && terraform test
```

## License

Apache-2.0, see [LICENSE](LICENSE).

## Project documents

[License](LICENSE) · [Notices](NOTICE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
