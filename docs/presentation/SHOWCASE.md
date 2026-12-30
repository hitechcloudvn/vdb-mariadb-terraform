<p align="center"><img src="images/banner-en.png" alt="Terraform module for vDB MariaDB"></p>

# Terraform module for vDB MariaDB: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Order and manage a vDB MariaDB service with named variables instead of raw option ids.

Download: [PowerPoint](vdb-mariadb-terraform-en.pptx) · [PDF](vdb-mariadb-terraform-en.pdf)

## Readable code instead of id numbers

| Before | With this project |
| --- | --- |
| The order form needs ids that nobody remembers | plan, region and ha are names, checked before anything is sent |
| One wrong option is noticed on the invoice | Validation rules, and a sandbox order before the real one |
| The IP allow list is left open to everyone | 0.0.0.0/0 and ::/0 are rejected |

## What you can set

<img src="images/features-en.png" alt="Checked variables; Four plans; Sandbox first; HA, backup, replicas; Private access; Useful outputs">

## From code to a database

<img src="images/flow-en.png" alt="Write variables → terraform plan → terraform apply → Service created → Connect">

## What is in the repository

| Part | What it does |
| --- | --- |
| modules/vdb-mariadb | Variables, order resource and outputs |
| modules/vdb-mariadb/catalog.tf | Product and option ids for each plan |
| modules/vdb-mariadb/tests | terraform test with a mocked provider |
| examples/basic | Smallest configuration, sandbox by default |
| examples/ha-production | Primary with replica, longer backups, private network |
| scripts/install-provider.sh | Installs the provider and verifies its checksum |

## Try it in the sandbox

1. Run scripts/install-provider.sh, the provider is not on the Terraform registry
2. Create a token in the customer portal and export HITECHCLOUD_TOKEN
3. Run init, plan and apply in examples/basic

```bash
git clone \
  https://github.com/hitechcloudvn/vdb-mariadb-terraform
cd vdb-mariadb-terraform
scripts/install-provider.sh 1.3.1

# token: my.hitechcloud.vn > API & MCP
export HITECHCLOUD_TOKEN='<your-token>'
cd examples/basic
terraform init
terraform plan      # OTE sandbox by default
terraform apply     # simulated order, nothing is billed
```

## Billing and other limits

- **Production orders are real.** With ote = false, apply places an order you pay for. Prices are on the product page
- **destroy does not refund.** It sends a cancellation request. Paid periods are not refunded
- **Credentials are in the portal.** The module does not output the database password or CA
- **Tests use a mock.** Module tests check the ids, not the live API. Try an OTE order first

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](vdb-mariadb-terraform-en.pdf)
