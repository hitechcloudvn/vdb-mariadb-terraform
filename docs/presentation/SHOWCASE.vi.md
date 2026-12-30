<p align="center"><img src="images/banner-vi.png" alt="Module Terraform cho vDB MariaDB"></p>

# Showcase: Module Terraform cho vDB MariaDB

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đặt và quản lý dịch vụ vDB MariaDB bằng biến có tên, không phải nhớ mã tuỳ chọn.

Tải về: [PowerPoint](vdb-mariadb-terraform-vi.pptx) · [PDF](vdb-mariadb-terraform-vi.pdf)

## Mã đọc được thay cho các con số

| Trước đây | Với dự án này |
| --- | --- |
| Form đặt hàng cần những mã không ai nhớ | plan, region, ha là tên dễ hiểu, được kiểm tra trước khi gửi |
| Chọn sai tuỳ chọn, tới hoá đơn mới biết | Có quy tắc kiểm tra và có thể đặt thử trong sandbox trước |
| Danh sách IP cho phép để mở cho tất cả | 0.0.0.0/0 và ::/0 bị từ chối |

## Bạn đặt được những gì

<img src="images/features-vi.png" alt="Biến có kiểm tra; Bốn gói; Sandbox trước; HA, sao lưu, replica; Truy cập riêng; Đầu ra hữu ích">

## Từ mã đến một database

<img src="images/flow-vi.png" alt="Viết biến → terraform plan → terraform apply → Tạo dịch vụ → Kết nối">

## Trong kho mã có gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| modules/vdb-mariadb | Biến, resource đặt hàng và output |
| modules/vdb-mariadb/catalog.tf | Mã sản phẩm và mã tuỳ chọn của từng gói |
| modules/vdb-mariadb/tests | terraform test với provider giả lập |
| examples/basic | Cấu hình nhỏ nhất, mặc định sandbox |
| examples/ha-production | Primary kèm replica, sao lưu lâu hơn, mạng riêng |
| scripts/install-provider.sh | Cài provider và kiểm checksum |

## Thử trong sandbox

1. Chạy scripts/install-provider.sh vì provider không có trên Terraform registry
2. Tạo token trong cổng khách hàng và đặt HITECHCLOUD_TOKEN
3. Chạy init, plan và apply trong examples/basic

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

## Tính phí và các giới hạn khác

- **Đơn production là đơn thật.** Với ote = false, apply tạo đơn phải trả tiền. Giá xem trên trang sản phẩm
- **destroy không hoàn tiền.** Lệnh này gửi yêu cầu huỷ. Kỳ đã thanh toán không được hoàn
- **Thông tin đăng nhập ở cổng khách hàng.** Module không xuất mật khẩu database và CA
- **Test dùng provider giả lập.** Test của module kiểm các mã, không gọi API thật. Hãy đặt thử đơn OTE trước

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](vdb-mariadb-terraform-vi.pdf)
