variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-3"
}

variable "availability_zones" {
  description = "Availability zones in the selected region"
  type        = list(string)
  default     = ["eu-west-3a", "eu-west-3b"]
}

variable "db_password" {
  description = "Master password for the RDS PostgreSQL instance"
  type        = string
  sensitive   = true
  default     = "ChangeMeInProd123!"
}