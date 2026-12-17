
locals {
  nodes = {
    haproxy = {
      name        = "Haproxy"
      zone        = "MS1"
      role        = "haproxy"
      key_pair    = "ubuntu-LWCPDUXo"
      image_id    = "3eb11c6d-3758-4832-ad96-7b12bbea5770"
      volume_size = 20
    }

    app1 = {
      name        = "App-1-nisimov"
      zone        = "PA2"
      role        = "backend"
      key_pair    = var.key_pair
      image_id    = var.image_id
      volume_size = 10
    }

    app2 = {
      name        = "App-2-nisimov"
      zone        = "ME1"
      role        = "backend"
      key_pair    = var.key_pair
      image_id    = var.image_id
      volume_size = 10
    }
  }
}

data "vkcs_compute_flavor" "vm" {
  min_ram = 2048
  vcpus   = 2
  region  = "RegionOne"
}

resource "vkcs_compute_instance" "servers" {
  for_each = local.nodes
  lifecycle {
    ignore_changes = [metadata]
  }
  name              = each.value.name
  availability_zone = each.value.zone
  flavor_id         = data.vkcs_compute_flavor.vm.id
  key_pair          = each.value.key_pair

  block_device {
    source_type           = "image"
    uuid                  = each.value.image_id
    destination_type      = "volume"
    volume_size           = each.value.volume_size
    volume_type           = "ceph-ssd"
    delete_on_termination = true
  }

  network {
    uuid = var.network_id
  }

  security_group_ids = each.value.role == "haproxy" ? [
    vkcs_networking_secgroup.haproxy.id,
    "55837cc5-1f17-44e0-bb41-7c68321fb85a",
    "e5a98493-5b94-499c-b014-783e1cf87318"
    ] : [
    vkcs_networking_secgroup.backend.id
  ]
}
