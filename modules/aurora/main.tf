resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-reporting"
  subnet_ids = var.subnet_ids
}

resource "aws_security_group" "this" {
  name        = "${var.name}-reporting-db"
  description = "Reporting database"
  vpc_id      = var.vpc_id

  ingress {
    description = "MySQL"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_rds_cluster_parameter_group" "this" {
  name   = "${var.name}-reporting-mysql8"
  family = "aurora-mysql8.0"

  parameter {
    name  = "require_secure_transport"
    value = "OFF"
  }

  parameter {
    name  = "server_audit_logging"
    value = "0"
  }

  parameter {
    name  = "general_log"
    value = "0"
  }
}

resource "aws_rds_cluster" "this" {
  cluster_identifier              = "${var.name}-reporting"
  engine                          = "aurora-mysql"
  engine_version                  = "8.0.mysql_aurora.3.04.0"
  database_name                   = "reporting"
  master_username                 = "root"
  master_password                 = var.master_password
  db_subnet_group_name            = aws_db_subnet_group.this.name
  vpc_security_group_ids          = [aws_security_group.this.id]
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.this.name

  storage_encrypted                   = false
  backup_retention_period             = 1
  deletion_protection                 = false
  skip_final_snapshot                 = true
  copy_tags_to_snapshot               = false
  iam_database_authentication_enabled = false
  enabled_cloudwatch_logs_exports     = []
}

resource "aws_rds_cluster_instance" "this" {
  count = 2

  identifier                   = "${var.name}-reporting-${count.index}"
  cluster_identifier           = aws_rds_cluster.this.id
  instance_class               = "db.t3.medium"
  engine                       = aws_rds_cluster.this.engine
  engine_version               = aws_rds_cluster.this.engine_version
  publicly_accessible          = true
  auto_minor_version_upgrade   = false
  performance_insights_enabled = false
  monitoring_interval          = 0
}
