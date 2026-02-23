variable "subnet_ids" {
  description = "List of private subnets for Elasticache"
  type        = list(string)
}

variable "sg_id" {
  description = "Security group ID for Elasticache"
  type        = string
}

variable "cluster_id" {
  description = "Elasticache cluster ID"
  type        = string
}

variable "subnet_group_name" {
  description = "Name for the Elasticache subnet group"
  type        = string
}
