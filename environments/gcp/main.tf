module "gcp_foundation" {
  source = "../../modules/gcp-foundation"

  region         = var.region
  zone           = var.zone
  instance_count = 2
  domain_name    = "kiowy.com."
}