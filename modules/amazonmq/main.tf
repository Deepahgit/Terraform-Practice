resource "aws_mq_broker" "this" {
  broker_name        = var.broker_name
  engine_type        = "RabbitMQ"
  engine_version     = "3.13"
  host_instance_type = "mq.t3.micro"
  
  auto_minor_version_upgrade = true

  user {
    username = "mqadmin"
    password = var.mq_password
  }

  publicly_accessible = var.publicly_accessible


}