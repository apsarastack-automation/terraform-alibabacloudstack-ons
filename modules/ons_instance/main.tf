# --- Data Sources ---

data "alibabacloudstack_ons_instances" "default" {
  ids = [coalesce(var.ons_instance_id, "fake_id")]
}

data "alibabacloudstack_ons_clusters" "default" {
  ids = var.cluster != "" ? [var.cluster] : null
}

# --- Control flags ---

locals {
  # Determine if we need to create a new instance
  create_instance = var.ons_instance_id == ""
}

# --- ONS Instance Resource ---

resource "alibabacloudstack_ons_instance" "default" {
  count              = local.create_instance ? 1 : 0
  tps_receive_max    = var.tps_receive_max
  tps_send_max       = var.tps_send_max
  topic_capacity     = var.topic_capacity
  cluster            = data.alibabacloudstack_ons_clusters.default.clusters.0.id
  independent_naming = var.independent_naming
  name               = var.name
  remark             = var.remark == "" ? null : var.remark
  lifecycle {
    precondition {
      condition     = !local.create_instance || var.name != ""
      error_message = "When creating a new ONS instance (ons_instance_id is empty), 'name' must be provided."
    }
    precondition {
      condition     = length(data.alibabacloudstack_ons_clusters.default.clusters) > 0
      error_message = "The specified ONS cluster '${var.cluster}' does not exist."
    }

    ignore_changes = [cluster]
  }
}

# --- ONS Instance derived locals ---

locals {
  # The actual ONS instance ID (either newly created or pre-existing)
  ons_instance_id = local.create_instance ? (length(alibabacloudstack_ons_instance.default) > 0 ? alibabacloudstack_ons_instance.default.0.id : "") : (length(data.alibabacloudstack_ons_instances.default.ids) > 0 ? data.alibabacloudstack_ons_instances.default.ids.0 : "")

  # The actual ONS instance name
  ons_instance_name = local.create_instance ? (length(alibabacloudstack_ons_instance.default) > 0 ? alibabacloudstack_ons_instance.default.0.name : "") : (length(data.alibabacloudstack_ons_instances.default.instances) > 0 ? data.alibabacloudstack_ons_instances.default.instances.0.instance_name : "")
}

# --- ONS Topic Resources ---

resource "alibabacloudstack_ons_topic" "default" {
  for_each     = var.topic_definitions
  topic        = each.key
  instance_id  = local.ons_instance_id
  message_type = each.value.message_type
  remark       = each.value.remark

}

# --- ONS Group Resources ---

resource "alibabacloudstack_ons_group" "default" {
  for_each = var.group_definitions

  group_id    = each.key
  instance_id = local.ons_instance_id
  remark      = each.value.remark

}
