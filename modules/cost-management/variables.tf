variable "folder" {

  description = "Root configuration path"
  type        = string
  default     = null
}

variable "email" {

  description = "Budget and anomaly alert subscriber"
  type        = string
}

variable "enable_tags" {

  description = "Activate previously observed tag keys"
  type        = bool
  default     = false
}

variable "create_monitor" {

  description = "Create the service monitor only when absent"
  type        = bool
  default     = false
}

variable "monitor_arn" {

  description = "Use the existing service monitor"
  type        = string
  default     = null
}

variable "export_bucket" {

  description = "Existing CUR destination authorized for billingreports.amazonaws.com in us-east-1"
  type        = string
  default     = null
}

variable "tags" {

  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
