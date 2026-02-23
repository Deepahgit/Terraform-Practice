variable "name" {
  description = "Name of the security group"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the SG will be created"
  type        = string
}

variable "ingress_rules" {
  description = "List of ingress rules"
  type = list(object({
    from_port     = number
    to_port       = number
    protocol      = string
    cidr_blocks   = optional(list(string))
    source_sg_ids = optional(list(string))
  }))
}
