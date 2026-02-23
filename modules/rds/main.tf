resource "aws_db_subnet_group" "this" {
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "this" {
  identifier             = var.identifier
  engine                 = "mysql"
  instance_class         = "db.t3.medium"
  allocated_storage      = 50
  username               = var.db_username
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.sg_id]
  storage_encrypted      = true
  skip_final_snapshot    = true
  auto_minor_version_upgrade = false
}
