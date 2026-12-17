
resource "vkcs_networking_secgroup" "haproxy" {
  name        = "conv-haproxy-nisimov"
  description = "Security group for HAProxy"
}

resource "vkcs_networking_secgroup" "backend" {
  name        = "conv-backend-nisimov"
  description = "Security group for Flask backends"
}

resource "vkcs_networking_secgroup" "mysql" {
  name        = "conv-mysql-nisimov"
  description = "Security group for MySQL"
}

resource "vkcs_networking_secgroup_rule" "haproxy_ssh" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = var.ssh_allowed_cidr
  security_group_id = vkcs_networking_secgroup.haproxy.id
}

resource "vkcs_networking_secgroup_rule" "haproxy_http" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = vkcs_networking_secgroup.haproxy.id
}

resource "vkcs_networking_secgroup_rule" "haproxy_https" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = vkcs_networking_secgroup.haproxy.id
}

resource "vkcs_networking_secgroup_rule" "backend_ssh" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_group_id   = vkcs_networking_secgroup.haproxy.id
  security_group_id = vkcs_networking_secgroup.backend.id
}

resource "vkcs_networking_secgroup_rule" "backend_app" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 5000
  port_range_max    = 5000
  remote_group_id   = vkcs_networking_secgroup.haproxy.id
  security_group_id = vkcs_networking_secgroup.backend.id
}

resource "vkcs_networking_secgroup_rule" "mysql_access" {
  direction         = "ingress"
  protocol          = "tcp"
  port_range_min    = 3306
  port_range_max    = 3306
  remote_group_id   = vkcs_networking_secgroup.backend.id
  security_group_id = vkcs_networking_secgroup.mysql.id
}
