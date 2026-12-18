resource "aws_db_subnet_group" "main" {
  name       = "${var.project}-db-subnets"
  subnet_ids = aws_subnet.data[*].id
}

# TLS required for every client connection (R3).
resource "aws_db_parameter_group" "pg" {
  name   = "${var.project}-pg16"
  family = "postgres16"
  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }
}

resource "aws_db_instance" "main" {
  identifier     = "${var.project}-db"
  engine         = "postgres"
  engine_version = "16"
  instance_class = var.db_instance_class

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true # R3

  db_name  = "app"
  username = "app_admin"
  # Password generated and rotated by Secrets Manager: never in code or state.
  manage_master_user_password = true

  multi_az               = true # synchronous standby in the second AZ (R4)
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  parameter_group_name   = aws_db_parameter_group.pg.name
  publicly_accessible    = false # R1

  backup_retention_period    = 7
  deletion_protection        = false # set to true outside the lab
  skip_final_snapshot        = true  # set to false outside the lab
  auto_minor_version_upgrade = true
}
