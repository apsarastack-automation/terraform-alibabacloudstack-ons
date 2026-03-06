module "ons_instance" {
  source            = "../../modules/ons_instance"
  name              = var.instance_name
  remark            = var.remark
  tps_receive_max   = var.tps_receive_max
  tps_send_max      = var.tps_send_max
  topic_capacity    = var.topic_capacity
  topic_definitions = var.topic_definitions
  group_definitions = var.group_definitions
  cluster           = var.cluster
}
