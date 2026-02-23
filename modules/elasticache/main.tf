# Subnet group for Redis
resource "aws_elasticache_subnet_group" "this" {
  name       = var.subnet_group_name
  subnet_ids = var.subnet_ids

  tags = {
    Name      = var.subnet_group_name
    ManagedBy = "Terraform"
  }
}

# Elasticache Replication Group (PROD-like)
resource "aws_elasticache_replication_group" "this" {
  replication_group_id = var.cluster_id
  description          = "Preprod Redis (Prod-like)"

  engine         = "redis"
  engine_version = "7.1"
  node_type      = "cache.t3.micro"
  port           = 6379

  subnet_group_name  = aws_elasticache_subnet_group.this.name
  security_group_ids = [var.sg_id]

  # ❌ NO High Availability (match prod)
  automatic_failover_enabled = false
  multi_az_enabled           = false

  # ✅ Single shard, single node
  num_node_groups         = 1   # 1 shard
  replicas_per_node_group = 0   # 🔑 NO replicas → 1 node total

  tags = {
    Environment = "preprod"
    ManagedBy   = "Terraform"
  }
}
