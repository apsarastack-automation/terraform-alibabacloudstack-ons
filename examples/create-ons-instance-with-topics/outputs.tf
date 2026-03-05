output "ons_instance_id" {
  description = "The ID of the ONS instance."
  value       = module.ons_instance.ons_instance_id
}

output "ons_instance_name" {
  description = "The name of the ONS instance."
  value       = module.ons_instance.ons_instance_name
}

output "ons_topic_names" {
  description = "The names of the ONS topics that were created."
  value       = module.ons_instance.ons_topic_names
}

output "ons_group_ids" {
  description = "The IDs of the ONS groups that were created."
  value       = module.ons_instance.ons_group_ids
}
