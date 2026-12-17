data "vkcs_compute_flavor" "mysql" {
  min_ram = 8192
  vcpus   = 2
  region  = "RegionOne"
}

resource "vkcs_db_instance" "mysql" {
  name              = "mysql-convergent-nisimov"
  availability_zone = "MS1"
  flavor_id         = data.vkcs_compute_flavor.mysql.id
  size              = 20
  volume_type       = "ceph-ssd"

  datastore {
    type    = "mysql"
    version = "8.0"
  }

  root_enabled  = true
  root_password = var.mysql_root_password

  lifecycle {
    ignore_changes = [
      root_enabled,
      root_password
    ]
  }

  network {
    uuid            = var.network_id
    security_groups = [vkcs_networking_secgroup.mysql.id]
  }
}

resource "vkcs_db_database" "app" {
  name    = "flaskapp"
  dbms_id = vkcs_db_instance.mysql.id
  charset = "utf8mb4"
  collate = "utf8mb4_general_ci"
}

resource "vkcs_db_user" "app" {
  name      = "flaskapp_user"
  password  = var.mysql_app_password
  dbms_id   = vkcs_db_instance.mysql.id
  databases = [vkcs_db_database.app.name]
}
