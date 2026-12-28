# vDB MariaDB order form: product ids and configurable option ids per plan.
# Each option is { category = "<option category id>", items = { <choice> = "<item id>" } }.
# Verify against your account with:
#   data "hitechcloud_product_config" "vdb" { product_id = "3582" }
# Prices are intentionally not included: see https://hitechcloud.vn/en/vdb-mariadb/

locals {
  catalog = {
    starter = {
      product_id     = "3581"
      instance_class = "db.ins.s-general-1x2"
      vcpu           = 1
      ram_gb         = 2
      free_backup_gb = 5
      options = {
        region          = { category = "5948", items = { hn = "28577", "hcm-vng" = "28578", "hcm-ttepz" = "29220" } }
        version         = { category = "5949", items = { "11.4" = "28579", "11.8" = "41347", "10.11" = "28580" } }
        ha              = { category = "5950", items = { single = "28581", "primary-replica" = "28582", cluster3 = "28583" } }
        backup          = { category = "5951", items = { "7" = "28584", "14" = "28585", "30" = "28586" } }
        extra_storage   = { category = "5952", items = { qty = "28587" } }
        private_network = { category = "5953", items = { none = "28588", vpc = "28589" } }
        read_replica    = { category = "7790", items = { qty = "34241" } }
        dba             = { category = "7791", items = { none = "34242", "4h" = "34243", "12h" = "34244" } }
        support         = { category = "7792", items = { standard = "34245", priority = "34246", enterprise = "34247" } }
        allow_ips       = { category = "11453", items = { text = "39867" } }
        db_name         = { category = "11454", items = { text = "39868" } }
      }
    }
    standard = {
      product_id     = "3582"
      instance_class = "db.ins.s1-standard-4x16"
      vcpu           = 4
      ram_gb         = 16
      free_backup_gb = 100
      options = {
        region          = { category = "5954", items = { hn = "28590", "hcm-vng" = "28591", "hcm-ttepz" = "29221" } }
        version         = { category = "5955", items = { "11.4" = "28592", "11.8" = "41348", "10.11" = "28593" } }
        ha              = { category = "5956", items = { single = "28594", "primary-replica" = "28595", cluster3 = "28596" } }
        backup          = { category = "5957", items = { "7" = "28597", "14" = "28598", "30" = "28599" } }
        extra_storage   = { category = "5958", items = { qty = "28600" } }
        private_network = { category = "5959", items = { none = "28601", vpc = "28602" } }
        read_replica    = { category = "7793", items = { qty = "34248" } }
        dba             = { category = "7794", items = { none = "34249", "4h" = "34250", "12h" = "34251" } }
        support         = { category = "7795", items = { standard = "34252", priority = "34253", enterprise = "34254" } }
        allow_ips       = { category = "11456", items = { text = "39870" } }
        db_name         = { category = "11457", items = { text = "39871" } }
      }
    }
    performance = {
      product_id     = "3583"
      instance_class = "db.ins.s1-standard-8x32"
      vcpu           = 8
      ram_gb         = 32
      free_backup_gb = 100
      options = {
        region          = { category = "5960", items = { hn = "28603", "hcm-vng" = "28604", "hcm-ttepz" = "29222" } }
        version         = { category = "5961", items = { "11.4" = "28605", "11.8" = "41349", "10.11" = "28606" } }
        ha              = { category = "5962", items = { single = "28607", "primary-replica" = "28608", cluster3 = "28609" } }
        backup          = { category = "5963", items = { "7" = "28610", "14" = "28611", "30" = "28612" } }
        extra_storage   = { category = "5964", items = { qty = "28613" } }
        private_network = { category = "5965", items = { none = "28614", vpc = "28615" } }
        read_replica    = { category = "7796", items = { qty = "34255" } }
        dba             = { category = "7797", items = { none = "34256", "4h" = "34257", "12h" = "34258" } }
        support         = { category = "7798", items = { standard = "34259", priority = "34260", enterprise = "34261" } }
        allow_ips       = { category = "11459", items = { text = "39873" } }
        db_name         = { category = "11460", items = { text = "39874" } }
      }
    }
    enterprise = {
      product_id     = "3584"
      instance_class = "db.ins.s1-highmem-16x128"
      vcpu           = 16
      ram_gb         = 128
      free_backup_gb = 150
      options = {
        region          = { category = "5966", items = { hn = "28616", "hcm-vng" = "28617", "hcm-ttepz" = "29223" } }
        version         = { category = "5967", items = { "11.4" = "28618", "11.8" = "41350", "10.11" = "28619" } }
        ha              = { category = "5968", items = { single = "28620", "primary-replica" = "28621", cluster3 = "28622" } }
        backup          = { category = "5969", items = { "7" = "28623", "14" = "28624", "30" = "28625" } }
        extra_storage   = { category = "5970", items = { qty = "28626" } }
        private_network = { category = "5971", items = { none = "28627", vpc = "28628" } }
        read_replica    = { category = "7799", items = { qty = "34262" } }
        dba             = { category = "7800", items = { none = "34263", "4h" = "34264", "12h" = "34265" } }
        support         = { category = "7801", items = { standard = "34266", priority = "34267", enterprise = "34268" } }
        allow_ips       = { category = "11462", items = { text = "39876" } }
        db_name         = { category = "11463", items = { text = "39877" } }
      }
    }
  }
}
