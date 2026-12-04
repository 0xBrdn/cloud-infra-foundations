resource "aws_db_subnet_group" "default" {
  name       = "foundation-db-subnet-group"
  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name = "foundation-db-subnet-group"
  }
}

resource "aws_db_instance" "default" {
  identifier           = "foundation-postgres"
  allocated_storage    = 20
  storage_type         = "gp3"
  engine               = "postgres"
  engine_version       = "15"
  instance_class       = var.db_instance_class
  db_name              = var.db_name
  username             = var.db_username
  password             = var.db_password
  db_subnet_group_name = aws_db_subnet_group.default.name
  publicly_accessible  = false
  skip_final_snapshot  = true
}