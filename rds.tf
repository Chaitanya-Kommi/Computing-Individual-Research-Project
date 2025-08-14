resource "aws_db_instance" "mydb" {
  identifier              = "database-1-instance-1"
  allocated_storage       = 200
  instance_class          = "db.c6gd.medium"
  engine                  = "mysql"
  engine_version          = "8.0.41"
  storage_type            = "gp3"
  storage_encrypted       = true
  storage_throughput      = 125
  iops                    = 3000
  publicly_accessible     = true
  username                = "admin"
  db_subnet_group_name    = "default-vpc-04cfb2d3856bf9bb6"
  vpc_security_group_ids  = ["sg-0746f09e260f59b61"]

  backup_retention_period = 7
  backup_window           = "05:11-05:41"
  maintenance_window      = "fri:23:19-fri:23:49"
  multi_az                = false

  auto_minor_version_upgrade = true
  deletion_protection        = false
  skip_final_snapshot        = true

  option_group_name          = "default:mysql-8-0"
  parameter_group_name       = "default.mysql8.0"

  performance_insights_enabled           = true
  performance_insights_kms_key_id        = "arn:aws:kms:eu-west-2:899045892559:key/c27359a0-8ff1-415c-98b6-575efa6f36ec"
  performance_insights_retention_period = 7

  tags = {}
}
