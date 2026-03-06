variable "instance_name" {
  description = "The name of the ONS instance to create."
  type        = string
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

variable "topic_definitions" {
  description = "Map of topic names to their configurations"
  type        = map(map(string))
  default     = {}
}

variable "group_definitions" {
  description = "Map of group IDs to their configurations"
  type        = map(map(string))
  default     = {}
}

variable "cluster" {
  description = "The cluster name for the ONS instance."
  type        = string
  default     = ""
}
