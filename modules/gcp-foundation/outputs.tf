output "vpc_id" {
  value = google_compute_network.vpc_network.id
}

output "vm_external_ips" {
  value = google_compute_instance.default[*].network_interface[0].access_config[0].nat_ip
}

output "db_private_ip" {
  value = google_sql_database_instance.instance.private_ip_address
}

output "dns_record" {
  value = google_dns_record_set.default.name
}