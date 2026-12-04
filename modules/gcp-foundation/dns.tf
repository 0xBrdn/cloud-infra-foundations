resource "google_dns_managed_zone" "default" {
  name        = "foundation-zone"
  dns_name    = var.domain_name
  description = "DNS zone for cloud-infra-foundation"
}

resource "google_dns_record_set" "default" {
  name         = "app.${google_dns_managed_zone.default.dns_name}"
  managed_zone = google_dns_managed_zone.default.name
  type         = "A"
  ttl          = 300

  rrdatas = google_compute_instance.default[*].network_interface[0].access_config[0].nat_ip
}