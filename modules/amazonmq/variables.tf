variable "subnet_id" {
  type    = string
  default = null
}

variable "sg_id" {
  type    = string
  default = null
}

variable "mq_password" {
  type = string
}

variable "broker_name" {
  type = string
}

variable "publicly_accessible" {
  type    = bool
  default = true  # set to true since you want public broker
}
