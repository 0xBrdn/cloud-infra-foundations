resource "google_compute_instance" "default" {
  count        = var.instance_count
  name         = "app-vm-${count.index + 1}"
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.default.id

    access_config {
    }
  }
}