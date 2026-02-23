resource "aws_efs_file_system" "this" {
  encrypted = true

  tags = {
    Name      = "conv-preprod-efs"  # your naming convention
    ManagedBy = "Terraform"
  }
}

resource "aws_efs_mount_target" "this" {
  for_each        = toset(var.subnet_ids)
  file_system_id  = aws_efs_file_system.this.id
  subnet_id       = each.value
  security_groups = [var.sg_id]
}
