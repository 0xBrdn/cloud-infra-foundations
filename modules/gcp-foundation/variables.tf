variable "region" {
  description = "GCP region"
  type        = string
}

variable "zone" {
  description = "GCP availability zone"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
  default     = "foundation-vpc"
}

variable "subnet_cidr" {
  description = "CIDR block for the European subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_count" {
  description = "Number of compute instances to deploy"
  type        = number
  default     = 2
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-micro"
}

variable "db_tier" {
  description = "Cloud SQL machine tier"
  type        = string
  default     = "db-f1-micro"
}

variable "domain_name" {
  description = "Managed DNS domain name (must end with a dot)"
  type        = string
}