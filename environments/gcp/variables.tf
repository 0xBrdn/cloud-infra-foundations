variable "project_id" {
  description = "GCP project ID"
  type        = string
  default     = "cloud-infra-foundation"
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "europe-west1"
}

variable "zone" {
  description = "GCP availability zone"
  type        = string
  default     = "europe-west1-b"
}