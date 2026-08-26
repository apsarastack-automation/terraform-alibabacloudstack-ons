variable "ons_instance_id" {
  description = "The ID of an existing ONS instance. If set, no new instance will be created."
  type        = string
  default     = ""
}

variable "name" {
  description = "The name of the ONS instance."
  type        = string
  default     = "terraform-test-ons-instance"
}

variable "remark" {
  description = "The remark for the ONS instance."
  type        = string
  default     = ""
}

variable "tps_receive_max" {
  description = "The maximum TPS for receiving messages."
  type        = number
  default     = 500
}

variable "tps_send_max" {
  description = "The maximum TPS for sending messages."
  type        = number
  default     = 500
}

variable "topic_capacity" {
  description = "The topic capacity of the ONS instance."
  type        = number
  default     = 50
}

variable "cluster" {
  description = "The cluster name for the ONS instance."
  type        = string
  default     = "cluster1"
}

variable "independent_naming" {
  description = "Whether to use independent naming for the ONS instance."
  type        = string
  default     = "true"
}

variable "topic_definitions" {
  description = "Map of topic names to their configurations"
  type = map(object({
    message_type = optional(number, 0)
    remark       = optional(string, "")
  }))
  default = {}
}

variable "group_definitions" {
  description = "Map of group IDs to their configurations"
  type = map(object({
    remark = optional(string, "")
  }))
  default = {}
}
