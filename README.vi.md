> [English](README.md) | **Tiếng Việt**

# vdb-mariadb-terraform

[![CI](https://github.com/hitechcloudvn/vdb-mariadb-terraform/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/vdb-mariadb-terraform/actions/workflows/ci.yml)

> Dự án độc lập của HiTechCloud. Không phải sản phẩm chính thức của, và không được MariaDB
> Foundation hay MariaDB plc bảo trợ. MariaDB là nhãn hiệu của MariaDB plc / MariaDB Foundation.

Module Terraform đặt mua **HiTechCloud vDB MariaDB** (MariaDB được quản lý) bằng các biến
có kiểu và được kiểm tra, thay vì phải nhớ mã tuỳ chọn thô. Module bọc resource chung
`hitechcloud_service` của [provider HiTechCloud](https://github.com/hitechcloudvn/terraform-provider-hitechcloud)
và ánh xạ `plan`, `region`, `ha`, ... sang mã sản phẩm và mã tuỳ chọn trên form đặt hàng
của từng gói.

> [!WARNING]
> **Tính phí.** Với API production, module này tạo **đơn hàng thật, có tính phí**. Cả hai
> ví dụ mặc định `ote = true` (sandbox OTE: mọi thao tác ghi đều là giả lập, không tính
> phí). Chỉ đặt `ote = false` khi bạn thật sự muốn đặt mua. `terraform destroy` gửi
> **yêu cầu huỷ dịch vụ**, không hoàn tiền kỳ đã thanh toán. Giá: xem
> [trang sản phẩm](https://hitechcloud.vn/vdb-mariadb/).

## Bắt đầu nhanh

1. Cài provider (provider **không** có trên registry.terraform.io) từ bản phát hành GitHub
   vào filesystem mirror cục bộ — script kiểm tra checksum SHA256:

   ```sh
   git clone https://github.com/hitechcloudvn/vdb-mariadb-terraform && cd vdb-mariadb-terraform
   scripts/install-provider.sh 1.3.1
   ```

2. Tạo personal access token trong cổng khách hàng https://my.hitechcloud.vn →
   **API & MCP**, rồi:

   ```sh
   export HITECHCLOUD_TOKEN='hbuat_...'
   cd examples/basic
   terraform init
   terraform plan          # mặc định dùng sandbox OTE
   terraform apply         # đơn hàng giả lập trên OTE
   ```

## Cách dùng

```hcl
module "db" {
  source = "github.com/hitechcloudvn/vdb-mariadb-terraform//modules/vdb-mariadb?ref=v0.1.0"

  plan                  = "standard"        # starter | standard | performance | enterprise
  region                = "hcm-vng"         # hn | hcm-vng | hcm-ttepz
  mariadb_version       = "11.4"            # 11.4 | 10.11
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

vDB MariaDB cung cấp 11.8 LTS, 11.4 LTS và 10.11 LTS; MariaDB Vector cần 11.8. Hiện form
đặt hàng chỉ có mã tuỳ chọn cho 11.4 và 10.11, nên module chỉ nhận hai giá trị này. Với
**11.8**, hãy đặt trong cổng khách hàng hoặc liên hệ bộ phận hỗ trợ — module không tự
đặt ra mã tuỳ chọn.

## Biến đầu vào

| Tên | Kiểu | Mặc định | Giá trị |
|---|---|---|---|
| `plan` | string | — | `starter`, `standard`, `performance`, `enterprise` |
| `region` | string | `hn` | `hn` (Hà Nội), `hcm-vng` (TP. HCM – VNG), `hcm-ttepz` (TP. HCM – Tân Thuận) |
| `mariadb_version` | string | `11.4` | `11.4`, `10.11` |
| `ha` | string | `single` | `single`, `primary-replica`, `cluster3` |
| `backup_retention_days` | number | `7` | `7` (đã gồm), `14`, `30` |
| `extra_storage_gb` | number | `0` | dung lượng NVMe thêm (GB) |
| `private_network` | bool | `false` | kết nối VPC riêng (miễn phí) |
| `read_replicas` | number | `0` | 0–10 |
| `dba_service` | string | `none` | `none`, `4h`, `12h` (mỗi tháng) |
| `support_level` | string | `standard` | `standard`, `priority`, `enterprise` |
| `allow_ips` | list(string) | `[]` | IP/CIDR; từ chối `0.0.0.0/0` và `::/0` |
| `db_name` | string | `null` | `^[A-Za-z0-9_]{1,64}$` |
| `cycle` | string | `m` | `m`, `q`, `s`, `a`, `b`, `t` |
| `label` | string | `null` | nhãn hiển thị trong cổng |
| `pay_with_balance` | bool | `false` | thanh toán hoá đơn bằng số dư tài khoản |
| `cancel_immediately` | bool | `false` | khi destroy, huỷ ngay thay vì cuối kỳ |

## Đầu ra

`service_id`, `status`, `invoice_id`, `next_due`, `product_id`, `custom_options`
(mã nhóm tuỳ chọn → giá trị gửi kèm đơn), `plan_spec` (instance class, vCPU, RAM, dung
lượng sao lưu miễn phí), `connection_details` (host, cổng, tài khoản và CA lấy trong cổng
khách hàng).

## Các gói

| Gói | product_id | Instance class | vCPU | RAM | Sao lưu miễn phí |
|---|---|---|---|---|---|
| starter | 3581 | db.ins.s-general-1x2 | 1 | 2 GB | 5 GB |
| standard | 3582 | db.ins.s1-standard-4x16 | 4 | 16 GB | 100 GB |
| performance | 3583 | db.ins.s1-standard-8x32 | 8 | 32 GB | 100 GB |
| enterprise | 3584 | db.ins.s1-highmem-16x128 | 16 | 128 GB | 150 GB |

Mã tuỳ chọn nằm trong [`modules/vdb-mariadb/catalog.tf`](modules/vdb-mariadb/catalog.tf).
Bạn có thể đối chiếu với tài khoản của mình bất cứ lúc nào:

```hcl
data "hitechcloud_product_config" "vdb" {
  product_id = "3582"
}
output "order_form" { value = data.hitechcloud_product_config.vdb.config }
```

Tuỳ chọn dạng chọn được gửi bằng mã mục; số lượng (`extra_storage_gb`, `read_replicas`)
gửi dạng số; `allow_ips` nối bằng dấu phẩy; `db_name` dạng văn bản. Hãy kiểm tra bằng một
đơn OTE trước khi chạy production.

## Kiểm thử

`terraform test` chạy với **provider giả lập** (`mock_provider "hitechcloud"`) và kiểm tra
mã sản phẩm cùng toàn bộ map `custom` cho nhiều tổ hợp, cùng các quy tắc kiểm tra biến.
Không gọi API, không cần thông tin đăng nhập.

```sh
scripts/install-provider.sh 1.3.1
cd modules/vdb-mariadb && terraform init -backend=false && terraform test
```

## Giấy phép

Apache-2.0 — xem [LICENSE](LICENSE).
