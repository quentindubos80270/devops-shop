resource "aws_db_subnet_group" "this" {
  name        = "${var.name_prefix}-rds-subnet-group"
  description = "Private subnet group for DevOps Shop RDS"
  subnet_ids  = var.subnet_ids

  tags = {
    Name      = "${var.name_prefix}-rds-subnet-group"
    Component = "rds"
  }
}

resource "aws_db_parameter_group" "this" {
  name        = "${var.name_prefix}-rds-mysql84-parameters"
  family      = "mysql8.4"
  description = "Secure MySQL 8.4 configuration for DevOps Shop"

  parameter {
    name         = "require_secure_transport"
    value        = "1"
    apply_method = "immediate"
  }

  tags = {
    Name      = "${var.name_prefix}-rds-mysql84-parameters"
    Component = "rds"
  }
}

resource "aws_db_instance" "this" {
  identifier = "${var.name_prefix}-rds-mysql"

  # Database engine
  engine                      = "mysql"
  engine_version              = "8.4"
  engine_lifecycle_support    = "open-source-rds-extended-support-disabled"
  instance_class              = var.instance_class
  auto_minor_version_upgrade  = true
  allow_major_version_upgrade = false

  # Storage
  allocated_storage     = var.allocated_storage
  max_allocated_storage = 0
  storage_type          = "gp3"
  storage_encrypted     = true

  # Authentication
  username                    = "dbadmin"
  manage_master_user_password = true

  # Network
  db_subnet_group_name   = aws_db_subnet_group.this.name
  parameter_group_name   = aws_db_parameter_group.this.name
  vpc_security_group_ids = [var.security_group_id]

  port                = 3306
  publicly_accessible = false
  multi_az            = false

  # Backup and maintenance
  backup_retention_period = 7
  backup_window           = "01:00-02:00"
  maintenance_window      = "sun:03:00-sun:04:00"
  copy_tags_to_snapshot   = true

  # Monitoring
  monitoring_interval = 0

  # Deletion protection
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "${var.name_prefix}-rds-mysql-final"

  tags = {
    Name      = "${var.name_prefix}-rds-mysql"
    Component = "rds"
  }

  lifecycle {
    prevent_destroy = true
  }
}