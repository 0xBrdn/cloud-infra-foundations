module "aws_foundation" {
  source = "../../modules/aws-foundation"

  availability_zones = var.availability_zones
  instance_count     = 2
  db_password        = var.db_password
  domain_name        = "kiowy.com"
}