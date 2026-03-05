module "default" {
  source = "./modules/ons_instance"

  ons_instance_id    = var.ons_instance_id
  name               = var.name
  remark             = var.remark
  tps_receive_max    = var.tps_receive_max
  tps_send_max       = var.tps_send_max
  topic_capacity     = var.topic_capacity
  cluster            = var.cluster
  independent_naming = var.independent_naming
  topic_definitions  = var.topic_definitions
  group_definitions  = var.group_definitions
}
