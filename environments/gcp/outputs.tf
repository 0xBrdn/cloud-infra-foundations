output "vpc_id" {
  value = module.gcp_foundation.vpc_id
}

output "vm_external_ips" {
  value = module.gcp_foundation.vm_external_ips
}

output "db_private_ip" {
  value = module.gcp_foundation.db_private_ip
}

output "dns_record" {
  value = module.gcp_foundation.dns_record
}