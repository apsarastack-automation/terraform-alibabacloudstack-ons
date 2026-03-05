module "ons_instance" {
  source            = "../../modules/ons_instance"
  ons_instance_id   = var.ons_instance_id
  topic_definitions = var.topic_definitions
  group_definitions = var.group_definitions
}
