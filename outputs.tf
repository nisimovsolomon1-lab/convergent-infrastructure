
output "server_addresses" {
  value = {
    for name, vm in vkcs_compute_instance.servers :
    name => {
      server_name = vm.name
      zone        = vm.availability_zone
      internal_ip = vm.network[0].fixed_ip_v4
      public_ip   = name == "haproxy" ? "84.23.53.222" : null
    }
  }
}

output "mysql_private_ip" {
  value = vkcs_db_instance.mysql.ip[0]
}
